# UC-NTM-004 Import Notams

## Summary
Periodically refreshes the NOTAM data used by UC-NTM-001..003: all current NOTAMs are downloaded from the ICAO API, stored in the database, and enriched with a geometry (circle / polygon / multipolygon), altitude limits and a spatial extent so they can be searched by airport, position and route.

## Actor
- **Notam Importer (Batch)**: console / scheduled job, no user interaction.

## Preconditions
- The database contains the FIR table (`icao_fir`), airports and OpenAIP airspaces (used for state codes, extents and airspace matching).
- The ICAO NOTAM API is reachable.

## Trigger
The batch job is started (manually or by a scheduler). The two steps run as separate scripts and must run in this order:
1. `Notam/IcaoImporter/NotamRetriever.php` (step A: download)
2. `Notam/IcaoImporter/NotamGeometryParser.php` (step B: geometry)

## Main Flow

### A. Download raw NOTAMs (`NotamRetriever`)
1. Read all distinct state codes from `icao_fir`.
2. Split the states into chunks of 10.
3. For each chunk, fetch the NOTAM list (JSON) from the ICAO API.
4. Delete the existing NOTAMs of these states from `icao_notam`.
5. Insert the fetched NOTAMs (`RawNotam`: notam id, country, type, location ICAO, start/end date, full JSON) into `icao_notam`.

### B. Parse geometry (`NotamGeometryParser`)
1. Delete all rows of the NOTAM geometry table.
2. Read the raw NOTAMs in chunks of 1000 (ordered by id).
3. For each chunk, load the extents of the referenced locations (FIR polygon or airport position).
4. For each NOTAM, parse the JSON into an `IcaoApiNotam` (including the Q-line, if present) and determine the geometry (`RawNotamGeometry`):
   - ICAO-format NOTAM: bottom/top altitude from F)/G) lines, else Q-line; then polygon, else circle (message variants 1-3), else Q-line circle.
   - Non-ICAO NOTAM: polygon, else circle (variants 1-3) from the full text.
5. Determine the DB extent, in priority: polygon, circle, Q-line circle, airport position + 5 NM, FIR polygon. NOTAMs without any extent are skipped.
6. For restricted / prohibited / danger NOTAMs (Q-codes RP, RR, RT, RD, RM), try to replace the geometry with a matching, intersecting OpenAIP airspace.
7. For polygons and multipolygons, calculate simplified variants for zoom levels 0-14 (variants with an identical number of points are merged into one zoom range).
8. Save the geometries (one row per zoom range with geometry, diameter and extent) to the geometry table.

## Alternative Flows / Error Handling
- **ICAO API error or timeout for a chunk** (A.3): the error is logged, the chunk is skipped and its existing NOTAMs stay unchanged; processing continues with the next chunk.
- **Empty result for a chunk**: existing NOTAMs of the chunk's states are deleted, nothing is inserted.
- **NOTAM JSON cannot be parsed** (B.4): the error is logged and the NOTAM is skipped (no geometry).
- **No geometry found**: the NOTAM is still saved with the extent fallback (airport / FIR), without geometry.

## Postconditions
- `icao_notam` contains the current NOTAMs of all states that were fetched successfully.
- The geometry table contains geometries and extents (per zoom range) for all NOTAMs with a determinable extent.

## Business Rules
- NOTAMs of a state are replaced as a whole on every import (no incremental update).
- Permanent NOTAMs (PERM) get an end date 100 years after the start date.
- Notam geometry is only reduced in accuracy / simplified for display; the original text is kept in the raw NOTAM.

## Related Entities
`RawNotam`, `RawNotamGeometry`, `RawNotamExtent`, `IcaoApiNotam`, `IcaoApiNotamQLine` (see `notam_import_entities.puml`).

## Notes / Known Limitations
- The FAA importer (`FaaApiNotam`, `FaaToIcaoNotamConverter`) converts FAA NOTAMs into the ICAO format, but no download step for FAA data exists yet.
- The ICAO API key is hard-coded in `NotamRetriever.php` (see `docs/SECURITY-REVIEW-2.md`, N5).
- The geometry table is cleared at the start of step B; NOTAM searches return no geometries until the step has finished.

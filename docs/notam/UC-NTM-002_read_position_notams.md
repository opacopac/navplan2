# UC-NTM-002 Read Position Notams

## Summary
The user sees the NOTAMs whose area covers a clicked map position within a time interval, e.g. in the map popup after clicking somewhere on the map (not on an airport).

## Actor
- **User** (pilot using the flight map; no login required).

## Preconditions
- NOTAMs and their geometries have been imported (UC-NTM-004).

## Trigger
The user clicks a position on the flight map that is not an airport; the popup loads the NOTAMs at the clicked position for the currently selected NOTAM time interval.

## Main Flow
1. The frontend requests the NOTAMs at the position: `GET /api/notam?longitude=<lon>&latitude=<lat>&tsinterval=<start>,<end>`.
2. The backend validates the parameters (`longitude`, `latitude` and `tsinterval` are mandatory).
3. The backend selects all NOTAMs whose validity overlaps the interval (`startdate <= interval end` and `enddate >= interval start`) and whose geometry extent intersects the position. Only the full-resolution geometry rows are considered (zoom max 255 or none). The airport / FIR name is added, results are ordered by start date, newest first.
4. Checklist NOTAMs (Q-code `KKKK`) are removed from the result.
5. The backend returns the list of NOTAMs (see `Notam` in `notam_domain_entities.puml`).
6. The frontend shows the NOTAMs in the map popup.

## Alternative Flows / Error Handling
- **No NOTAMs at the position**: an empty list is returned.
- **Missing or invalid `longitude` / `latitude` / `tsinterval`**: the request is rejected with an error (invalid argument).
- **NOTAM without geometry**: it still has an extent (airport + 5 NM or FIR, see UC-NTM-004) and is therefore found if the position lies within that extent.

## Postconditions
None (read-only).

## Business Rules
- Only NOTAMs whose validity period overlaps the requested interval are returned.
- A NOTAM matches if the position intersects its extent, not necessarily its exact geometry.
- Checklist NOTAMs (Q-code `KKKK`) are never returned.
- NOTAMs are sorted by start date, newest first.

## Related Entities
`Notam`, `NotamGeometry` (see `notam_domain_entities.puml`).

## Implementation References
- Backend: `Notam/Rest/Service/NotamController`, `Notam/Domain/Service/NotamService::searchByPosition`, `Notam/Persistence/Query/DbNotamSearchByPositionQuery`.
- Frontend: `NotamService.readByPosition`, `RestNotamRepoService`, `FlightMapEffects.getOverlayNotams$`.

# UC-NTM-001 Read Airport Notams

## Summary
The user sees the NOTAMs that apply to an airport (or other ICAO location) within a time interval, e.g. in the map popup of an airport.

## Actor
- **User** (pilot using the flight map; no login required).

## Preconditions
- NOTAMs have been imported (UC-NTM-004).

## Trigger
The user clicks an airport on the flight map; the popup loads the NOTAMs of the airport for the currently selected NOTAM time interval.

## Main Flow
1. The frontend requests the NOTAMs of the airport: `GET /api/notam?icao=<ICAO>&tsinterval=<start>,<end>`.
2. The backend validates the parameters (`icao` and `tsinterval` are mandatory).
3. The backend selects all NOTAMs with the given location ICAO whose validity overlaps the interval (`startdate <= interval end` and `enddate >= interval start`), ordered by start date, newest first. The airport / FIR name is added from the airport and FIR tables.
4. Checklist NOTAMs (Q-code `KKKK`) are removed from the result.
5. The backend returns the list of NOTAMs (see `Notam` in `notam_domain_entities.puml`).
6. The frontend shows the NOTAMs in the airport popup.

## Alternative Flows / Error Handling
- **No NOTAMs found**: an empty list is returned; the popup shows no NOTAMs.
- **Missing or invalid `icao` / `tsinterval`**: the request is rejected with an error (invalid argument).
- **Non-ICAO-format NOTAM**: returned like any other, but without decoded Q-code information (`isIcaoFormat = false`).

## Postconditions
None (read-only).

## Business Rules
- Only NOTAMs whose validity period overlaps the requested interval are returned.
- NOTAMs are matched by the location ICAO code only; no geometry is evaluated.
- Checklist NOTAMs (Q-code `KKKK`) are never returned.
- NOTAMs are sorted by start date, newest first.

## Related Entities
`Notam`, `NotamQCode` (see `notam_domain_entities.puml`).

## Implementation References
- Backend: `Notam/Rest/Service/NotamController`, `Notam/Domain/Service/NotamService::searchByIcao`, `Notam/Persistence/Query/DbNotamSearchByIcaoQuery`.
- Frontend: `NotamService.readByIcao`, `RestNotamRepoService`, `FlightMapEffects.getOverlayNotams$`.

# UC-NTM-003 Read Route Notams

## Summary
The user gets the NOTAMs that lie along a flight route (including the alternate) within a maximum distance from the route and within a time interval.

## Actor
- **User** (pilot with a flight route; no login required).

## Preconditions
- NOTAMs and their geometries have been imported (UC-NTM-004).
- A flight route with at least one waypoint is available.

## Trigger
The user requests the NOTAMs for a flight route. Note: the backend endpoint exists, but no frontend client calls it yet (the frontend NOTAM service only offers read by extent, position and ICAO).

## Main Flow
1. The client sends the route: `POST /api/notam` with the parameters `flightroute` (route with waypoints), `maxdist` (maximum distance from the route) and `tsinterval` (`<start>,<end>`).
2. The backend validates the request (a POST without `flightroute` is rejected).
3. The backend takes all waypoints of the route including the alternate.
4. It builds a search box around each route segment (consecutive waypoint pair) with the maximum distance; for a single waypoint, one box around the point.
5. It selects all NOTAMs whose validity overlaps the interval and whose geometry extent intersects at least one of the boxes. The airport / FIR name and the geometry are added; results are ordered by start date, newest first.
6. Checklist NOTAMs (Q-code `KKKK`) are removed from the result.
7. The backend returns the list of NOTAMs (see `Notam` in `notam_domain_entities.puml`).

## Alternative Flows / Error Handling
- **Route without waypoints**: an empty list is returned.
- **Missing `flightroute`** in the POST request: the request is rejected ("invalid POST request - flightroute required").
- **No NOTAMs along the route**: an empty list is returned.
- **Same NOTAM matches several segments / geometry zoom rows**: the query joins the geometry table, so the result may contain duplicates (to be verified).

## Postconditions
None (read-only).

## Business Rules
- Only NOTAMs whose validity period overlaps the requested interval are returned.
- A NOTAM matches if its extent intersects the corridor of any route segment (maximum distance on both sides).
- The alternate is part of the route.
- Checklist NOTAMs (Q-code `KKKK`) are never returned.
- NOTAMs are sorted by start date, newest first.

## Related Entities
`Notam`, `NotamGeometry` (see `notam_domain_entities.puml`).

## Implementation References
- Backend: `Notam/Rest/Service/NotamController` (POST), `Notam/Rest/Converter/RestNotamByRouteRequestConverter`, `Notam/Domain/Service/NotamService::searchByRoute`, `Notam/Persistence/Query/DbNotamSearchByRouteQuery`.

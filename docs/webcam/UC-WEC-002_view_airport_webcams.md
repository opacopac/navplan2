# UC-WEC-002 View Airport Webcams

## Summary
The user sees the webcams of an airport as a list in the airport's map popup (info tab). Webcams assigned to an airport are not drawn on the map (UC-WEC-001), they only appear in the popup of their airport.

## Actor
- **User** (pilot using the flight map; no login required).

## Preconditions
- Webcams with an airport ICAO are stored in the database.

## Trigger
The user clicks an airport on the flight map and the airport popup is opened.

## Main Flow
1. The frontend loads the details of the clicked airport from the Aerodrome service: `GET /api/airport?id=<id>` or `GET /api/airport?icao=<ICAO>` (single ICAO).
2. The backend reads the airport and its sub-items. If the airport has an ICAO code, this includes its webcams: all webcams whose airport ICAO equals the airport's ICAO.
3. The backend returns the airport including the list of webcams (`name`, `url`, `pos`, `airport_icao`; see `Webcam` in `webcam_entities.puml`).
4. The frontend shows the webcams in the info tab of the airport popup, one entry per webcam with a video icon and the webcam name.

## Alternative Flows / Error Handling
- **Airport without webcams**: the list is empty and the webcam section is not shown in the popup.
- **Airport without ICAO code**: no webcams are loaded (they are matched by ICAO only).
- **Several airports requested by ICAO list** (`icao=LSZH,LSZB`): the airports are returned without webcams.
- **Airport not found / request fails**: handled by the Aerodrome service; no webcams are shown.

## Postconditions
None (read-only).

## Business Rules
- Webcams are assigned to an airport by the airport ICAO code.
- Airport webcams are only shown in the airport popup, not as markers on the map (UC-WEC-001).
- There is no webcam-specific REST endpoint for airports; the webcams are part of the airport response.
- Clicking a webcam entry opens the webcam (UC-WEC-003).

## Related Entities
`Webcam` (see `webcam_entities.puml`), `Airport` (see `docs/aerodrome/aerodrome_entities.puml`).

## Implementation References
- Backend: `Aerodrome/Rest/Controller/AirportController`, `Aerodrome/Domain/Service/AirportService::loadAirportSubItems`, `Webcam/Domain/Query/IWebcamByIcaoQuery`, `Webcam/Persistence/Query/DbWebcamByIcaoQuery`.
- Frontend: `RestAirportConverter` (maps `webcams`), `MapPopupAirportInfoTabComponent` (list and `onWebcamClicked`).

# UC-WEC-001 View Webcams on Map

## Summary
The user sees webcam markers on the flight map for the visible map area. Only webcams that are not assigned to an airport are shown on the map; airport webcams are shown in the airport popup (UC-WEC-002).

## Actor
- **User** (pilot using the flight map; no login required).

## Preconditions
- Webcams are stored in the database.

## Trigger
The user moves or zooms the map (after the map movement has settled, `mapMovedDebounced`).

## Main Flow
1. The frontend checks whether the webcams need to be reloaded (see Business Rules).
2. If the map zoom level is at least 10, the frontend requests the webcams for the visible extent, enlarged by the configured oversize factor: `GET /api/webcams?minlon=..&minlat=..&maxlon=..&maxlat=..`.
3. The backend validates the parameters (all four extent values are mandatory).
4. The backend selects all webcams without an airport ICAO whose position lies within the extent.
5. The backend returns the list of webcams (`name`, `url`, `pos`, `airport_icao`; see `Webcam` in `webcam_entities.puml`).
6. The frontend stores the webcams and the loaded extent / zoom in the webcam state and draws one marker per webcam on the map.

## Alternative Flows / Error Handling
- **Zoom level below 10**: no request is sent; the webcam list is emptied and no markers are shown.
- **Extent already loaded**: if the new visible extent is still within the previously loaded (enlarged) extent, nothing is reloaded.
- **No webcams in the extent**: an empty list is returned; no markers are shown.
- **Missing or invalid extent parameters**: the request is rejected with an error (invalid argument).
- **Unsupported HTTP method**: the request is rejected with an error (only `GET` is supported).
- **Request fails**: the error is logged; the markers are not updated.

## Postconditions
None on the server (read-only). The frontend webcam state holds the webcams, extent and zoom of the last load.

## Business Rules
- Webcams are only loaded and shown from zoom level 10 upwards.
- The extent is enlarged by the oversize factor, so small map moves do not trigger a reload.
- A reload happens when the visible extent leaves the loaded extent, or when the zoom crosses from below 10 to 10 or above.
- Webcams with an airport ICAO are never returned by this query (shown at the airport instead, UC-WEC-002).

## Related Entities
`Webcam` (see `webcam_entities.puml`).

## Implementation References
- Backend: `Webcam/Rest/Service/WebcamController`, `Webcam/Domain/Query/IWebcamByExtentQuery`, `Webcam/Persistence/Query/DbWebcamByExtentQuery`, `Webcam/Rest/Model/RestWebcamConverter`; routing `/api/webcams` in `php-app/api/.htaccess`.
- Frontend: `WebcamEffects.updateWebcams$`, `WebcamRestService.readWebcamsByExtent`, `OlWebcam` (marker drawing).
- REST model: `webcam_rest_service.puml`.

# UC-WEC-003 Open Webcam URL

## Summary
The user opens a webcam: its URL (the webcam page or image) is opened in a new browser window / tab.

## Actor
- **User** (pilot using the flight map; no login required).

## Preconditions
- A webcam is visible to the user, either as a marker on the map (UC-WEC-001) or as an entry in the airport popup (UC-WEC-002).

## Trigger
The user
- clicks a webcam marker on the flight map, or
- clicks a webcam entry (video icon + name) in the info tab of an airport popup.

## Main Flow
1. The frontend determines the clicked webcam (map item click: data item of type webcam; popup: the clicked list entry).
2. The frontend dispatches the `WebcamActions.show` action with the webcam.
3. The webcam effect (`openWebcamAction$`) opens the webcam's `url` in a new browser window / tab (`window.open`).

## Alternative Flows / Error Handling
- **Popup blocked by the browser**: the webcam is not opened (no error handling in the application).
- **Webcam URL no longer valid**: the external page shows its own error; the application does not check the URL.
- **Click on the map without hitting a map item**: nothing is opened.

## Postconditions
- The webcam page is open in a separate browser window / tab. The application state is unchanged and there is no backend call.

## Business Rules
- Webcams are always opened externally (the application does not embed or proxy the webcam content).
- The URL is taken as stored in the webcam data, without modification.
- Opening a webcam from the map does not open an overlay or popup.

## Related Entities
`Webcam` (see `webcam_entities.puml`).

## Implementation References
- Frontend only: `FlightMapEffects` (map click on a webcam data item dispatches `WebcamActions.show`), `MapPopupAirportInfoTabComponent.onWebcamClicked`, `WebcamEffects.openWebcamAction$`.

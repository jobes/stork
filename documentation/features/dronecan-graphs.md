# DroneCAN graphs

Open **Settings → Instruments and connection → Open DroneCAN tools → Graphs**.
Select a received message (including its source node and ECU/tank/radio instance),
select a numeric parameter, then press **Add to graph**. Capture starts when the
series is added. Repeating Generator messages can be observed when they are
received back from the CAN network; local sends are not fabricated as reception.

The X axis is local receive time. Each series has a color and its own Y range.
Tap a series card to display its colored Y axis; every card shows that series'
actual minimum, maximum and unit. This allows RPM and temperatures on the same
plot without assigning them misleading shared units. Use the color button to
choose one of eight colors, the settings button for Auto/manual minimum and
maximum, and the close button to remove a series. Manual input accepts decimal
commas and negative numbers, and requires finite minimum < maximum.

Drag horizontally to explore time, pinch to zoom, or use a mouse wheel and zoom
buttons on Linux. A manual Y range additionally supports vertical dragging and
pinching for the selected series. A gesture pauses following the live edge;
**Live** or **Reset view** returns to the latest 30 seconds.
**Pause view** freezes the time window while capture continues. Time windows
range from one second to ten minutes. Auto Y follows values in the visible window, including interpolated line
segments crossing its edges. Changing readings use their actual spread so small
GPS movements remain visible; only constant readings use a fallback range. Missing readings break the line and are never
interpolated. Reopening manual Y settings preserves the full numeric precision
of both bounds.

## Data and limits

The transport exposes accepted **broadcasts** with copied payload bytes and a
connection-boundary event. Service requests/responses are excluded. The graph
repository projects numeric values from the same decoded fields as Messages;
it never replaces or alters the flight telemetry pipeline. Unsupported message IDs and malformed payloads are
ignored. Known fields retain their DSDL names; temperatures are shown in °C.
The supported broadcasts are:

- EngineRPM (20120), complete reciprocating engine Status (1120), including all
  fields of each of 0–16 cylinders.
- IndicatedAirspeed (1021), FuelTankStatus (1129), StaticPressure (1028).
- NodeStatus (341), GNSS Fix2 (1063), radio FastStatus (20122) and FullStatus (20123).

Fix2 retains raw covariance entries. The six-element diagonal representation
and full 6×6 representation additionally expose correctly separated position
and velocity covariance and derived accuracy; other lengths remain raw fields.

NaN, infinity, unavailable sensor readings and connection boundaries break a
line rather than producing a zero reading. Isolated valid samples remain visible
as points on either side of a gap. Sources with different node IDs or
instance IDs never share samples. Previously discovered array fields remain
selectable when a later message temporarily shortens the array.

Capture and series settings survive tab/route changes for the app session.
History is memory-only, bounded to ten minutes and 6,000 samples per series,
12 series and 128 discovered message sources. Rendering is throttled to 5 Hz;
samples are captured at receive rate within these bounds. Color, range and
viewport changes go through validated controller commands. No new dependency or
CAN request is required. [Messages](dronecan-messages.md) is a separate passive receive log.

## Verification

Domain tests cover source isolation, gaps, automatic/manual ranges, retention
and time navigation. Repository tests cover all 1120 fields, unit conversion,
unavailable readings and malformed payloads. Widget tests exercise selecting
multiple fields, editing color/range, validation, panning, wheel zoom, live
capture and compact English/Slovak layouts with large text. Visual fixtures cover
phone/tablet portrait/landscape in both themes.

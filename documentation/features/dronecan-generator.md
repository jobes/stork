# DroneCAN test message generator

The **DroneCAN** workspace (`/dronecan`) is opened from **Settings →
Instruments and connection → Open DroneCAN tools**. It contains **Overview**,
**Generator**, **Graphs** and **Messages** tabs. Overview is the default; [Graphs](dronecan-graphs.md) plots received numeric
parameters and [Messages](dronecan-messages.md) logs received transfers. The optional
`section` query parameter selects `overview`, `generator`, `graphs` or `messages`.
Connection status and diagnostics are confined to [Overview](dronecan-overview.md)
to preserve room in the other tabs.

The main drawer has no DroneCAN entry. The instrument list, node details and
configuration stay in Instruments and connection settings; the workspace does
not duplicate them.

## Messages and validation

The message type is a read-only dropdown: users select one of the listed types
without editing the displayed text or opening a software keyboard. The full
DSDL name and data type ID are shown below it. Selecting the current type again
preserves the draft and send statistics. Structured editors support:

| Type | ID | Fields |
| --- | --- | --- |
| `stork.equipment.ice.EngineRPM` | 20120 | State, ECU index, load, RPM, throttle |
| `uavcan.equipment.ice.reciprocating.Status` | 1120 | All engine, sensor and per-cylinder fields; 0–16 cylinders |
| `uavcan.equipment.air_data.IndicatedAirspeed` | 1021 | Airspeed and variance |
| `uavcan.equipment.ice.FuelTankStatus` | 1129 | Fuel percent, volume, consumption, temperature, tank ID |

Fields explicitly label their input units (rpm, m/s, cm³, cm³/min, K and °C).
Values must be finite and within the displayed bounds; negative Celsius CHT
values are accepted down to absolute zero. Decimal commas are accepted.

**Engine status (1120)** exposes the complete standard Status payload:

- Engine: state, all 30 flag bits (decimal or `0x` hexadecimal mask), load, RPM,
  throttle, ECU index and the full 3-bit spark-plug usage value.
- Engine sensors: spark dwell, atmospheric and manifold pressure, manifold and
  coolant temperatures, oil pressure/temperature, fuel pressure, fuel consumption
  and consumed fuel volume.
- A separate, always-open **Cylinder N** card for each of 0–16 cylinders, with
  CHT, EGT, ignition timing, injection time and lambda. No cylinder tabs are used.

All temperature inputs use °C and are converted to Kelvin on the wire. Timing
uses ms/degrees, pressures kPa, fuel cm³/min and cm³. Floating sensor readings may
be empty (or `NaN`) to encode unavailable data. Finite values are checked against
the displayed bounds; signed ignition timing is supported. New cylinders have
CHT 150 °C and other readings empty. Decreasing the cylinder count retains hidden
drafts for later re-expansion. An empty array is valid and produces a 35-byte
payload. Reserved padding is always zero.

Edits during repeat take effect only after **Apply values**, replacing the
complete active payload atomically. The final cylinder array uses tail-array
optimization without a count prefix: payload size is 35 + 10 × cylinder count.
A Status broadcast updates all its sensor fields at the receiver, including any
readings explicitly sent as unavailable.

**Custom message (hex)** accepts a 16-bit decimal data type ID, a hexadecimal
64-bit data type signature (optional `0x` prefix), and an encoded payload of
0–1023 bytes. Hex bytes may be separated by whitespace. The signature must
match the message's DSDL definition. The payload excludes CAN frame headers,
transfer CRC and tail bytes; libcanard handles framing and fragmentation.
This mode broadcasts messages, not service requests or responses.

Technical details show the data type ID, all 64 signature bits and the encoded
payload. They describe the edited draft; unapplied edits are visibly marked.

## Sending session

**Add message** creates another independent draft. The chips above the editor
select a message and show its type, stable session number and running interval.
Switching selection preserves each draft and repeat stream. Removing a message
cancels its own timer; at least one editable message remains.

Several messages can repeat concurrently with different intervals. A further
message can be sent manually while those repeats continue. Even two messages
of the same data type retain independent payloads (for example different ECU
indexes); they share the correct per-type DroneCAN transfer ID sequence.

- **Send once** immediately broadcasts one message through the gateway socket,
  without waiting for the background TX timer. A quiet sent counter beside the
  button updates after each success. There is no snackbar, cooldown or busy
  overlay, so successive clicks each send a message.
- **Start repeating** sends the first message immediately and then uses the
  selected interval (100–60000 ms, shortcuts 100/500/1000 ms). Each broadcast
  flushes its frames immediately; this is not a real-time timing guarantee.
- During repetition, field edits remain a draft until **Apply values** replaces
  the complete active payload for the next tick. Invalid drafts cannot replace
  the active payload. Type, custom ID/signature and interval stay locked until
  repetition stops.
- **Stop** cancels future repetitions. Already queued transfers can still be
  transmitted by the transport pump.

The app-session Riverpod notifier owns a timer and draft for each message.
Switching tabs, opening a node configuration dialog or returning to the map
preserves them. **Stop** in the editor stops only the selected message.
An app-level strip **above the Navigator** shows the active type/interval for
one repeat or the number of active repeats, and provides **Open generator** and
**Stop all**, including while dialogs are open. This works even when an idle
message is selected. The Navigator subtree stays mounted when the strip changes.

Sending requires an allocated, non-anonymous Stork node ID. Connection reset,
gateway change and background/hidden/detached lifecycle stop every repeat.
A send failure stops only the affected message; other streams continue and a
dismissible error notice stays visible in the global strip. Reconnection or lifecycle resume never starts it automatically.
Unexpected stops leave a dismissible notice in the global strip. Draft values
are retained in memory, not persisted across app launches.

Counts and timestamps report messages **sent to the gateway socket**. A native
queue rejection, socket exception or rejected datagram is reported as a failure
and does not increment the count. Successful socket writes do not prove remote
receipt by the gateway or a CAN instrument.
Sending uses the real bus and does not inject synthetic values directly into
Stork's telemetry provider. Broadcast transfer IDs are shared per data type ID
with the app's normal broadcasts, regardless of which Dart encoder sends them.

## Verification

Tests cover byte-level encoding and existing decoder compatibility, float16
rounding and limits, full 64-bit signatures, malformed raw payloads, immediate
and periodic sending, atomic edits, disconnect/background/failure cancellation,
tab switching, independent streams of the same type, manual sending alongside
repeats, per-message failure/removal and Stop all above node dialogs. Widget tests cover English/Slovak,
both themes and enlarged text on a compact phone viewport.

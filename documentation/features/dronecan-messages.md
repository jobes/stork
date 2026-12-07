# DroneCAN message log

Open **Settings → Instruments and connection → Open DroneCAN tools → Messages**.
The receive log has columns **Received at → Source → To → ID → Message → Type**,
with local time formatted as `HH:mm:ss.SSS`. Rows are chronological, oldest first;
equal timestamps retain arrival order. The newest row follows automatically
while the reader is at the bottom. Scrolling into history preserves that position;
**Latest messages** returns to the bottom. Narrow screens scroll horizontally,
and landscape phones initially collapse the filter controls.

## Capture and filters

**Stop** stops adding rows while preserving existing history and filters.
**Start** clears the previous rows and retention counters and begins a new
capture, keeping the filters. Messages received while stopped are not backfilled. This only affects Messages: flight telemetry, graphs and Generator
continue normally. Capture starts on first opening Messages and persists across
subsequent tab/route changes for the app session.

Filters combine with AND and operate on retained rows without altering capture:

- Message: an exact numeric data type ID, or a case-insensitive substring of the
  full known DSDL name. Unknown types remain searchable by numeric ID.
- Source: exact node ID, 0–127 (0 includes anonymous broadcasts).
- Destination: exact node ID, or case-insensitive `All` for broadcasts. An empty
  field matches every destination. Invalid node filters show inline errors.

History is memory-only, bounded to 2,000 complete transfers and 2 MiB of payload
bytes. The oldest rows are removed when either bound is exceeded, with a visible
removed-row count. Refresh notifications are coalesced to at most 5 Hz; arrivals
are retained at receive rate within these bounds. Decoding happens on demand. Filter controls scroll within the available space
when the software keyboard is open, including landscape phones.

## Details

Click/tap a row to open a stable snapshot. It shows the full date and receive
time, source/destination, ID/name and transfer kind. Expand **Transfer details**
for transfer ID, priority, size and integrity. Numeric and text fields are grouped,
including separate per-cylinder groups for complete engine Status 1120, version
and hardware groups for GetNodeInfo, and typed parameter values for GetSet.
Temperatures use °C with explicit units. Unavailable values remain unavailable.
Reserved NodeStatus modes retain their transmitted numeric values with an
`unknown` label, including status nested in GetNodeInfo responses.
The original payload is always available as a selectable hexadecimal dump.

Messages and Graphs share one broadcast-field decoder and DSDL type catalog.
The flight telemetry pipeline remains separate. StaticPressure includes
its variance, and Fix2 retains both heights, all three NED velocity components,
all covariance entries and the optional ECEF position/velocity block. Raw integer
DSDL coordinates and heights retain their original field names and units.

Structured decoding covers the app's known broadcast types and its known service
requests/responses: GetNodeInfo, GetTransportStats, RestartNode, param.GetSet,
param.ExecuteOpcode, file.BeginFirmwareUpdate, file.Read and radio Control.
Engine Status 1120 requires a complete 35-byte header and 0–16 complete
10-byte cylinder records; incomplete records are marked invalid.
An unknown type remains visible with its ID and original bytes; its fields cannot
be guessed without a DSDL schema. Malformed/CRC-invalid payloads are explicit.
CAN-FD transfers are retained as raw payloads; the existing classic-CAN DSDL
parsers are not applied to their different dynamic-array layout.

## Passive transport observation

Messages observes Cannelloni DATA datagrams at the socket boundary, independently
of the active libcanard node. Consequently, it can record unknown message types
and services between other nodes, which the active node would reject. Only
traffic actually forwarded by the selected gateway can be observed. Locally
transmitted frames are not fabricated as reception.

The passive receiver validates packet boundaries, extracts extended CAN IDs,
separates broadcast/request/response namespaces, reconstructs interleaved v0
transfers by source/type/destination, checks toggles and transfer IDs, and resets
partial assemblies on reconnect. It requires a start and end frame; incomplete
transfers, CAN error/RTR/standard frames and malformed datagrams are not rows.
Partial assemblies expire after two seconds, with a maximum of 128 concurrent
assemblies and 8,192 payload bytes per transfer. Known multi-frame types have their
signature-seeded CRC verified; unknown signatures are explicitly unverified.
Single-frame transfers have no transfer CRC. None of these diagnostics modify
flight telemetry reception or its type acceptance policy.

Tests cover passive addressing, anonymous IDs, multi-frame CRC against an
independent CCITT fixture, interleaving, malformed frames, timeouts, reset,
retention, combined filters, service namespaces, parsing, stop/start, provider
lifecycle, compact English/Slovak layouts and phone/tablet visual snapshots.

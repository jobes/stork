# DroneCAN connection overview

**Overview** is the default tab of the DroneCAN tools opened from Settings →
Instruments and connection. Generator, Graphs and Messages have no repeated
connection header. `/dronecan?section=overview` selects this tab explicitly;
`?section=generator` still opens the generator directly.

## Connection identity

Overview displays the current connection status, selected gateway name, IP
address and UDP port, Stork's local UDP port and allocated node ID. While the
socket is connected but node ID allocation is pending, the node row says so.
After disconnection, the selected gateway identity and previous traffic counts
remain available for diagnosis; unavailable local port and node ID use a dash.

## Local UDP counters

The counters measure the Stork Cannelloni socket, including normal telemetry,
DNA/heartbeat, requests/responses and test broadcasts. They are **UDP datagrams**,
not DroneCAN transfers or individual CAN frames. One datagram may hold multiple
frames; this is why packet totals differ from the generator's sent-message
counts. A successful send means the local socket accepted the complete datagram,
not that the gateway or instrument acknowledged it.

| Value | Meaning |
| --- | --- |
| Packets sent | Complete datagrams accepted by the local socket |
| Packets received | Every datagram received on the active socket, including invalid ones |
| Invalid received packets | Unsupported version/opcode, truncated/malformed frame list, invalid DLC, trailing bytes, or payload above the native receive-buffer limit |
| Send errors | Rejected datagrams or synchronous socket send exceptions; failed sends do not increase sent totals |
| Socket errors | Asynchronous socket errors, unexpected stream closure, or a socket exception during connection |
| Data sent/received | Total bytes and current KB/s in the same row, for successful sends / all received datagrams |
| Last packet received | Time of the most recent datagram, including an invalid one |
| Counting since | Start of the current selected-gateway session |

Invalid packets are a **subset** of received packets. These diagnostics do not
claim to count DroneCAN CRC/transfer errors, CAN bus errors or sequence gaps.
Malformed-packet inspection is observational and does not change the existing
native receive path or connection watchdog behavior.

Counts survive socket reconnects and disconnection. Selecting another gateway
resets all counters and timestamps. They are in memory only. Snapshot objects
are immutable; the UI samples them once per second while Overview is mounted,
without polling remote nodes or rebuilding the UI on every datagram.

Rates use byte-counter differences divided by the actual elapsed sample time
from a monotonic stopwatch (not an assumed one-second interval). KB/s uses
1024 bytes per KB, matching the existing total-size formatter. The first sample
shows zero until a rate can be measured. No traffic produces zero; changed
gateway/session or decreasing counters reset the baseline instead of producing
a negative rate or spike. Closing Overview stops its sampling timer.

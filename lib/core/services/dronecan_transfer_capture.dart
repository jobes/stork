import 'dart:typed_data';

import '../models/dronecan_transfer.dart';
import 'dronecan_type_catalog.dart';

/// Passive DroneCAN v0 reassembly at the Cannelloni socket boundary. Unlike the
/// active libcanard node this observer retains unknown types and services for
/// any destination. It cannot validate an unknown type's multi-frame CRC without
/// its DSDL signature; that limitation is carried with the captured transfer.
class DroneCanTransferCapture {
  static const maxPayload = 8192, maxPending = 128;
  static const timeout = Duration(seconds: 2);
  final _pending = <String, _Assembly>{};
  void reset() => _pending.clear();

  Iterable<DroneCanTransfer> receive(Uint8List data, DateTime at) sync* {
    _pending.removeWhere((_, a) => at.difference(a.startedAt) > timeout);
    if (data.length < 5 ||
        data.length > 65507 ||
        data[0] != 2 ||
        data[1] != 0) {
      return;
    }
    final count = (data[3] << 8) | data[4];
    // Validate the entire packet before allowing any frame to change state.
    var offset = 5;
    for (var i = 0; i < count; i++) {
      if (offset + 5 > data.length) return;
      final fd = data[offset + 4] & 0x80 != 0;
      final length = data[offset + 4] & 0x7f;
      if (length > (fd ? 64 : 8)) return;
      offset += 5 + (fd ? 1 : 0) + length;
      if (offset > data.length) return;
    }
    if (offset != data.length) return;
    final bytes = ByteData.sublistView(data);
    offset = 5;
    for (var i = 0; i < count; i++) {
      final id = bytes.getUint32(offset, Endian.big);
      final fd = data[offset + 4] & 0x80 != 0;
      final length = data[offset + 4] & 0x7f;
      offset += 5 + (fd ? 1 : 0);
      final frame = Uint8List.sublistView(data, offset, offset + length);
      offset += length;
      // Extended data frames only; ignore CAN error/RTR and standard CAN IDs.
      if (id & 0xe0000000 != 0x80000000 || length == 0) continue;
      final transfer = _frame(id & 0x1fffffff, frame, fd, at);
      if (transfer != null) yield transfer;
    }
  }

  DroneCanTransfer? _frame(int id, Uint8List frame, bool fd, DateTime at) {
    final source = id & 0x7f;
    final service = id & 0x80 != 0;
    final kind = !service
        ? DroneCanTransferKind.broadcast
        : id & 0x8000 != 0
        ? DroneCanTransferKind.request
        : DroneCanTransferKind.response;
    final destination = service ? (id >> 8) & 0x7f : null;
    if (service && (source == 0 || destination == 0)) return null;
    final typeId = service
        ? (id >> 16) & 0xff
        : source == 0
        ? (id >> 8) & 3
        : (id >> 8) & 0xffff;
    final tail = frame.last;
    final start = tail & 0x80 != 0, end = tail & 0x40 != 0;
    final toggle = (tail >> 5) & 1, tid = tail & 31;
    final key = '${id & 0xffffff}/$fd';
    if (source == 0 && !(start && end)) return null;
    Uint8List payload;
    var integrity = DroneCanTransferIntegrity.singleFrame;
    if (start && end) {
      _pending.remove(key);
      if (toggle != 0) return null;
      payload = Uint8List.fromList(frame.sublist(0, frame.length - 1));
    } else {
      if (start) {
        _pending.remove(key);
        if (toggle != 0 || frame.length != (fd ? 64 : 8)) return null;
        if (_pending.length >= maxPending) _pending.remove(_pending.keys.first);
        _pending[key] = _Assembly(id, tid, at)..append(frame);
        return null;
      }
      final assembly = _pending[key];
      if (assembly == null) return null;
      if (assembly.id != id ||
          assembly.tid != tid ||
          assembly.toggle != toggle ||
          (!end && frame.length != (fd ? 64 : 8)) ||
          assembly.length + frame.length - 1 > maxPayload + 2) {
        _pending.remove(key);
        return null;
      }
      assembly.append(frame);
      if (!end) return null;
      _pending.remove(key);
      final raw = assembly.bytes.takeBytes();
      if (raw.length < 2) return null;
      payload = Uint8List.fromList(raw.sublist(2));
      final signature = droneCanType(typeId, kind)?.signature;
      if (signature == null) {
        integrity = DroneCanTransferIntegrity.unverified;
      } else {
        final expected = raw[0] | (raw[1] << 8);
        integrity = droneCanTransferCrc(signature, payload) == expected
            ? DroneCanTransferIntegrity.verified
            : DroneCanTransferIntegrity.invalid;
      }
    }
    return DroneCanTransfer(
      receivedAt: at,
      sourceNodeId: source,
      destinationNodeId: destination,
      dataTypeId: typeId,
      kind: kind,
      transferId: tid,
      priority: (id >> 24) & 31,
      payload: payload,
      integrity: integrity,
      canFd: fd,
    );
  }
}

class _Assembly {
  _Assembly(this.id, this.tid, this.startedAt);
  final int id, tid;
  final DateTime startedAt;
  final bytes = BytesBuilder(copy: false);
  var length = 0, toggle = 0;
  void append(Uint8List frame) {
    // Own each fragment: the datagram buffer is allowed to be reused.
    bytes.add(Uint8List.fromList(frame.sublist(0, frame.length - 1)));
    length += frame.length - 1;
    toggle ^= 1;
  }
}

/// CRC-16-CCITT, signature serialized little endian, as in libcanard v0.
int droneCanTransferCrc(int signature, Uint8List payload) {
  var crc = 0xffff;
  void add(int byte) {
    crc ^= byte << 8;
    for (var i = 0; i < 8; i++) {
      crc = ((crc << 1) ^ (crc & 0x8000 != 0 ? 0x1021 : 0)) & 0xffff;
    }
  }

  for (var shift = 0; shift < 64; shift += 8) {
    add((signature >> shift) & 0xff);
  }
  for (final byte in payload) {
    add(byte);
  }
  return crc;
}

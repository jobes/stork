import 'dart:typed_data';

import '../models/cannelloni_traffic_statistics.dart';

/// Records datagrams at the socket boundary without publishing a UI update
/// for every packet. Validation is diagnostic only; it does not change RX.
class CannelloniTrafficCounter {
  CannelloniTrafficCounter({this.maxPacketLength = 4096});

  final int maxPacketLength;
  int _sentPackets = 0;
  int _receivedPackets = 0;
  int _invalidPackets = 0;
  int _sendErrors = 0;
  int _socketErrors = 0;
  int _sentBytes = 0;
  int _receivedBytes = 0;
  DateTime? _startedAt;
  DateTime? _lastReceivedAt;

  CannelloniTrafficStatistics get snapshot => CannelloniTrafficStatistics(
    sentPackets: _sentPackets,
    receivedPackets: _receivedPackets,
    invalidPackets: _invalidPackets,
    sendErrors: _sendErrors,
    socketErrors: _socketErrors,
    sentBytes: _sentBytes,
    receivedBytes: _receivedBytes,
    startedAt: _startedAt,
    lastReceivedAt: _lastReceivedAt,
  );

  void reset(DateTime now) {
    _sentPackets = 0;
    _receivedPackets = 0;
    _invalidPackets = 0;
    _sendErrors = 0;
    _socketErrors = 0;
    _sentBytes = 0;
    _receivedBytes = 0;
    _startedAt = now;
    _lastReceivedAt = null;
  }

  void recordSent(int bytes) {
    _sentPackets++;
    _sentBytes += bytes;
  }

  void recordSendError() => _sendErrors++;
  void recordSocketError() => _socketErrors++;

  void recordReceived(Uint8List data, DateTime now) {
    _receivedPackets++;
    _receivedBytes += data.length;
    _lastReceivedAt = now;
    if (!_isValidDataPacket(data)) _invalidPackets++;
  }

  bool _isValidDataPacket(Uint8List data) {
    if (data.length < 5 ||
        data.length > maxPacketLength ||
        data[0] != 2 ||
        data[1] != 0) {
      return false;
    }
    final count = (data[3] << 8) | data[4];
    var offset = 5;
    for (var i = 0; i < count; i++) {
      if (offset + 5 > data.length) return false;
      final lengthField = data[offset + 4];
      final fd = (lengthField & 0x80) != 0;
      final length = lengthField & 0x7f;
      if (length > (fd ? 64 : 8)) return false;
      offset += 5 + (fd ? 1 : 0) + length;
      if (offset > data.length) return false;
    }
    return offset == data.length;
  }
}

import '../../../../core/models/dronecan_field.dart';
import '../../../../core/models/dronecan_transfer.dart';

class DroneCanLogEntry {
  const DroneCanLogEntry(this.sequence, this.transfer, this.name);
  final int sequence;
  final DroneCanTransfer transfer;
  final String? name;
}

/// Message details use the same decoded fields as other diagnostic tools.
typedef DroneCanMessageField = DroneCanField;

enum DroneCanDecodeStatus { decoded, unknown, invalid, canFd }

class DroneCanMessageDetails {
  const DroneCanMessageDetails(this.status, [this.fields = const []]);
  final DroneCanDecodeStatus status;
  final List<DroneCanMessageField> fields;
}

/// Filters operate on stored rows, so editing filters never loses capture data.
class DroneCanMessageFilter {
  const DroneCanMessageFilter({
    this.message = '',
    this.source = '',
    this.destination = '',
  });
  final String message, source, destination;
  bool get validSource => _validNode(source);
  bool get validDestination =>
      destination.trim().toLowerCase() == 'all' || _validNode(destination);
  static bool _validNode(String s) {
    if (s.trim().isEmpty) return true;
    final n = int.tryParse(s.trim());
    return n != null && n >= 0 && n <= 127;
  }

  bool matches(DroneCanLogEntry entry) {
    if (!validSource || !validDestination) return false;
    final transfer = entry.transfer;
    final text = message.trim().toLowerCase();
    final number = int.tryParse(text);
    if (text.isNotEmpty &&
        (number != null
            ? transfer.dataTypeId != number
            : !(entry.name ?? '').toLowerCase().contains(text))) {
      return false;
    }
    if (source.trim().isNotEmpty &&
        transfer.sourceNodeId != int.parse(source.trim())) {
      return false;
    }
    if (destination.trim().isNotEmpty) {
      final target = destination.trim().toLowerCase() == 'all'
          ? null
          : int.parse(destination.trim());
      if (transfer.destinationNodeId != target) return false;
    }
    return true;
  }
}

/// Chronological bounded capture. Equal millisecond timestamps retain arrival
/// order. The byte limit also protects against streams of large file transfers.
class DroneCanMessageLog {
  static const maxEntries = 2000, maxBytes = 2 * 1024 * 1024;
  final entries = <DroneCanLogEntry>[];
  var paused = false, discarded = 0, retainedBytes = 0;
  var filter = const DroneCanMessageFilter();
  var _sequence = 0;
  void receive(DroneCanTransfer transfer, String? name) {
    if (paused) return;
    final entry = DroneCanLogEntry(++_sequence, transfer, name);
    var low = 0, high = entries.length;
    while (low < high) {
      final middle = (low + high) ~/ 2;
      if (entries[middle].transfer.receivedAt.isAfter(transfer.receivedAt)) {
        high = middle;
      } else {
        low = middle + 1;
      }
    }
    entries.insert(low, entry);
    retainedBytes += transfer.payload.length;
    while (entries.length > maxEntries || retainedBytes > maxBytes) {
      retainedBytes -= entries.removeAt(0).transfer.payload.length;
      discarded++;
    }
  }

  List<DroneCanLogEntry> get visible =>
      entries.where(filter.matches).toList(growable: false);
}

import 'dart:typed_data';

import '../native/dronecan/file_management.dart';

/// Client-side remote file requests. Independent of firmware file serving.
abstract interface class DroneCanFileTransport {
  Future<Uint8List> requestFile(
    int nodeId,
    FileService service,
    Uint8List payload,
  );
}

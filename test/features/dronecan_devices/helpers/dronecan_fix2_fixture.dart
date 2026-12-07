import 'dart:typed_data';

import 'package:stork/core/native/dronecan/bit_writer.dart';

Uint8List fix2PayloadWithCovariance(List<int> covarianceBits) {
  final w = BitWriter(Uint8List(150));
  w.writeUint(0, 56);
  w.writeUint(0, 56);
  w.writeUint(0, 3);
  w.skip(13);
  w.writeUint(27, 8);
  w.writeInt(1700000000, 37);
  w.writeInt(4800000000, 37);
  w.writeInt(100000, 27);
  w.writeInt(100000, 27);
  for (var i = 0; i < 3; i++) {
    w.writeFloat32(1);
  }
  w.writeUint(10, 6);
  w.writeUint(3, 2);
  w.writeUint(0, 4);
  w.writeUint(0, 6);
  w.writeUint(covarianceBits.length, 6);
  for (final bits in covarianceBits) {
    w.writeUint(bits, 16);
  }
  w.writeUint(0x3c00, 16);
  return w.toPayload();
}

import 'dart:ffi';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/native/dronecan/dronecan_transfer_ids.dart';

void main() {
  tearDown(disposeAllTransferIds);

  test('broadcast transfer sequences are shared per data type ID', () {
    final rpm = getBroadcastTransferIdFor(20120);
    expect(rpm.value, 0);
    rpm.value = 7;
    expect(getBroadcastTransferIdFor(20120).address, rpm.address);
    expect(getBroadcastTransferIdFor(20120).value, 7);
    final airspeed = getBroadcastTransferIdFor(1021);
    expect(airspeed.address, isNot(rpm.address));
    expect(airspeed.value, 0);
    // Service requests retain their independent sequence registry.
    expect(getTransferIdFor(String).address, isNot(rpm.address));
  });

  test('disposal removes sequences for the next transport lifecycle', () {
    getBroadcastTransferIdFor(20120).value = 19;
    disposeAllTransferIds();
    expect(getBroadcastTransferIdFor(20120).value, 0);
  });
}

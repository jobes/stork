import 'dart:typed_data';
import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/native/dronecan/dronecan_message.dart';
import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/core/services/cannelloni_service_io.dart';

/// Simulates device processing independently of the caller request timeout.
class _SlowDevice extends CannelloniService {
  _SlowDevice([this.latency = const Duration(seconds: 5)]);
  final Duration latency;
  @override
  Future<Uint8List> sendRequest({
    required int destinationNodeId,
    required int dataTypeId,
    required int dataTypeSignature,
    required Uint8List payload,
    Duration timeout = const Duration(seconds: 1),
    required Type transferIdKey,
    DroneCanPriority priority = DroneCanPriority.highest,
  }) => Future.delayed(latency, () => Uint8List(2)).timeout(timeout);
}

void main() {
  test('file finalization accepts a device response after five seconds', () {
    fakeAsync((clock) {
      var complete = false;
      Object? failure;
      _SlowDevice()
          .requestFile(42, FileService.write, fileWritePayload('a.txt', 0, []))
          .then<void>(
            (_) {
              complete = true;
            },
            onError: (Object e) {
              failure = e;
            },
          );
      clock.elapse(const Duration(seconds: 4));
      expect(complete, isFalse);
      expect(failure, isNull);
      clock.elapse(const Duration(seconds: 1));
      expect(complete, isTrue);
      expect(failure, isNull);
    });
  });
  test('an unresponsive file request times out at ten seconds', () {
    fakeAsync((clock) {
      Object? failure;
      _SlowDevice(const Duration(seconds: 11))
          .requestFile(42, FileService.write, fileWritePayload('a.txt', 0, []))
          .then<void>(
            (_) => fail('Expected timeout'),
            onError: (Object e) {
              failure = e;
            },
          );
      clock.elapse(const Duration(seconds: 9));
      expect(failure, isNull);
      clock.elapse(const Duration(seconds: 1));
      expect(failure, isA<TimeoutException>());
    });
  });
}

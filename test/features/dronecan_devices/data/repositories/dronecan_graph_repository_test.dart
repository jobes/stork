import 'dart:math' as math;

import '../../helpers/dronecan_fix2_fixture.dart';

import 'package:stork/core/native/dronecan/dronecan_broadcast_decoder.dart';

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/models/dronecan_broadcast.dart';
import 'package:stork/core/native/dronecan_types.dart';
import 'package:stork/features/dronecan_devices/data/repositories/dronecan_generator_repository_impl.dart';
import 'package:stork/features/dronecan_devices/data/repositories/dronecan_graph_repository_impl.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_generator.dart';

void main() {
  test(
    '1120 exposes every sensor and cylinder, converts Kelvin and retains gaps',
    () {
      final template = DroneCanMessageTemplate.engineStatus;
      final encoded = encodeDroneCanTestMessage(template, {
        ...template.defaults,
        'cylinder_count': '2',
        'cht_1': '175',
        'egt_1': '600',
        'ignition_timing_deg_1': '-12',
        'cht_2': '',
        'oil_pressure': '200',
        'coolant_temperature': '90',
      });
      final frame = decodeDroneCanGraphFrame(
        DroneCanBroadcast(
          receivedAt: DateTime(2026),
          nodeId: 7,
          dataTypeId: 1120,
          payload: encoded.payload,
        ),
      )!;
      final fields = {for (final v in frame.values) v.name: v};
      expect(frame.instance, 'ECU 0');
      expect(fields.length, 28); // 18 engine fields, 5 per cylinder.
      expect(
        fields['cylinders[0].cylinder_head_temperature']!.value,
        closeTo(175, .3),
      );
      expect(
        fields['cylinders[0].exhaust_gas_temperature']!.value,
        closeTo(600, .3),
      );
      expect(fields['cylinders[0].ignition_timing_deg']!.value, -12);
      expect(fields['cylinders[1].cylinder_head_temperature']!.value, isNull);
      expect(fields['oil_pressure']!.value, 200);
      expect(fields['coolant_temperature']!.unit, '°C');
    },
  );
  test('malformed and unsupported broadcasts are ignored, NaN is a gap', () {
    DroneCanBroadcast event(int id, Uint8List payload) => DroneCanBroadcast(
      receivedAt: DateTime(2026),
      nodeId: 7,
      dataTypeId: id,
      payload: payload,
    );
    expect(decodeDroneCanGraphFrame(event(1120, Uint8List(1))), isNull);
    expect(decodeDroneCanGraphFrame(event(12345, Uint8List(40))), isNull);
    final bytes = Uint8List(6);
    ByteData.sublistView(bytes).setFloat32(0, double.nan, Endian.little);
    expect(
      decodeDroneCanGraphFrame(event(StaticPressure.messageId, bytes))!.values
          .firstWhere((value) => value.name == 'static_pressure')
          .value,
      isNull,
    );
  });
  for (final length in [0, 3, 6, 36]) {
    test(
      'Fix2 covariance length $length retains raw entries and uses correct units',
      () {
        final bits = List.filled(length, 0x3c00);
        if (length == 6) {
          bits.setAll(0, [0x4400, 0x4880, 0x4c00, 0x3c00, 0x4000, 0x4200]);
        }
        if (length == 36) {
          bits[0] = 0x4400;
          bits[7] = 0x4880;
          bits[14] = 0x4c00;
          bits[21] = 0x3c00;
          bits[28] = 0x4000;
          bits[35] = 0x4200;
          bits[9] =
              0x5400; // A cross term must never become a velocity variance.
        }
        final payload = fix2PayloadWithCovariance(bits);
        final frame = decodeDroneCanGraphFrame(
          DroneCanBroadcast(
            receivedAt: DateTime(2026),
            nodeId: 7,
            dataTypeId: 1063,
            payload: payload,
          ),
        )!;
        final fields = {for (final v in frame.values) v.name: v};
        final decoded = decodeDroneCanBroadcastFields(1063, payload);
        for (final raw in decoded) {
          expect(fields[raw.name]!.value, raw.value);
          expect(fields[raw.name]!.unit, raw.unit);
        }
        expect(
          fields.keys.where((name) => name.startsWith('covariance[')),
          hasLength(length),
        );
        if (length == 6 || length == 36) {
          expect(fields['position_covariance[0]']!.value, 4);
          expect(fields['position_covariance[0]']!.unit, 'm²');
          expect(fields['velocity_covariance[0]']!.value, 1);
          expect(fields['velocity_covariance[0]']!.unit, '(m/s)²');
          expect(
            fields['horizontal_accuracy']!.value,
            closeTo(math.sqrt(13), .00001),
          );
          expect(fields['vertical_accuracy']!.value, 4);
          if (length == 6) {
            expect(fields['position_covariance[3]'], isNull);
          }
          if (length == 36) {
            expect(fields['position_covariance[4]']!.value, 9);
            expect(fields['velocity_covariance[4]']!.value, 2);
            expect(fields['velocity_covariance[8]']!.value, 3);
          }
        } else {
          expect(
            fields.keys.where(
              (name) => name.startsWith('position_covariance['),
            ),
            isEmpty,
          );
          expect(fields['horizontal_accuracy']!.value, isNull);
        }
      },
    );
  }
}

import 'package:stork/core/models/dronecan_broadcast.dart';
import 'package:stork/features/dronecan_devices/data/repositories/dronecan_graph_repository_impl.dart';
import 'package:stork/core/native/dronecan/bit_writer.dart' as wire;

import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/models/dronecan_transfer.dart';
import 'package:stork/core/native/dronecan_types.dart';
import 'package:stork/core/services/dronecan_type_catalog.dart';
import 'package:stork/features/dronecan_devices/data/repositories/dronecan_generator_repository_impl.dart';
import 'package:stork/features/dronecan_devices/data/repositories/dronecan_messages_repository_impl.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_generator.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_message_log.dart';

import '../../helpers/fake_dronecan_messages_repository.dart';

void main() {
  for (final isDefault in [false, true]) {
    for (final length in [0, 127, 128, 129, 255]) {
      test(
        'GetSet response ${isDefault ? 'default' : 'current'} string length $length respects the byte limit',
        () {
          final w = wire.BitWriter(Uint8List(270));
          final text = 'a' * length;
          for (final defaultField in [false, true]) {
            w.skip(5);
            if (defaultField == isDefault) {
              w.writeUint(ParamValueType.string.tag, 3);
              w.writeUint(length, 8);
              for (final byte in text.codeUnits) {
                w.writeUint(byte, 8);
              }
            } else {
              w.writeUint(ParamValueType.empty.tag, 3);
            }
          }
          w.skip(16); // Empty maximum and minimum numeric values.
          for (final byte in 'STR'.codeUnits) {
            w.writeUint(byte, 8);
          }
          final payload = w.toPayload();
          final detail = decodeDroneCanMessage(
            messageTestTransfer(
              id: GetSetResponse.messageId,
              kind: DroneCanTransferKind.response,
              destination: 42,
              payload: payload,
            ),
          );
          if (length > paramMaxStringLength) {
            expect(
              () => GetSetResponse.fromPayload(payload),
              throwsFormatException,
            );
            expect(detail.status, DroneCanDecodeStatus.invalid);
          } else {
            final parsed = GetSetResponse.fromPayload(payload);
            expect(parsed.name, 'STR');
            expect(
              (isDefault ? parsed.defaultValue : parsed.value)!.stringValue,
              text,
            );
            expect(detail.status, DroneCanDecodeStatus.decoded);
            final field = detail.fields.singleWhere(
              (field) => field.name == (isDefault ? 'default_value' : 'value'),
            );
            expect(field.children.last.value, text);
          }
        },
      );
    }
  }

  for (var count = 0; count <= 15; count++) {
    test(
      'FullStatus microphone gain count $count respects the eight-entry limit',
      () {
        final w = wire.BitWriter(Uint8List(40));
        w.skip(74); // Fixed fields before the microphone gain array.
        w.writeUint(count, 4);
        final gains = List.generate(count, (i) => 50 + i);
        for (final gain in gains) {
          w.writeUint(gain, 7);
        }
        w.writeUint(3, 5);
        for (final code in 'ACTSTB'.codeUnits) {
          w.writeUint(code, 8);
        }
        final payload = w.toPayload();
        final detail = decodeDroneCanMessage(
          messageTestTransfer(
            id: VhfRadioFullStatus.messageId,
            payload: payload,
          ),
        );
        if (count > 8) {
          expect(
            () => VhfRadioFullStatus.fromPayload(payload),
            throwsFormatException,
          );
          expect(detail.status, DroneCanDecodeStatus.invalid);
        } else {
          final parsed = VhfRadioFullStatus.fromPayload(payload);
          expect(parsed.micGain, gains);
          expect(parsed.activeStationName, 'ACT');
          expect(parsed.standbyStationName, 'STB');
          expect(detail.status, DroneCanDecodeStatus.decoded);
          expect(
            detail.fields
                .where((field) => field.name.startsWith('mic_gain['))
                .map((field) => field.value),
            gains,
          );
        }
      },
    );
  }

  test(
    '1120 decodes every cylinder in a separate group with Celsius units',
    () {
      final template = DroneCanMessageTemplate.engineStatus;
      final payload = encodeDroneCanTestMessage(template, {
        ...template.defaults,
        'cht_1': '175',
        'egt_2': '650',
      }).payload;
      final detail = decodeDroneCanMessage(
        messageTestTransfer(id: 1120, payload: payload),
      );
      expect(detail.status, DroneCanDecodeStatus.decoded);
      final cylinder = detail.fields.firstWhere(
        (f) => f.name == 'cylinders[0]',
      );
      expect(cylinder.children.length, 5);
      final cht = cylinder.children.firstWhere(
        (f) => f.name == 'cylinder_head_temperature',
      );
      expect(cht.value, closeTo(175, .3));
      expect(cht.unit, '°C');
      expect(detail.fields.where((f) => f.children.isNotEmpty).length, 2);
    },
  );
  test('service and broadcast IDs have separate names and request union values decode', () {
    expect(
      droneCanType(1, DroneCanTransferKind.broadcast)!.name,
      contains('Allocation'),
    );
    expect(
      droneCanType(1, DroneCanTransferKind.request)!.name,
      contains('GetNodeInfo'),
    );
    final request = GetSetRequest.byName(
      'engine.name',
      value: const ParamValue.string('Motor'),
    );
    final detail = decodeDroneCanMessage(
      messageTestTransfer(
        id: 11,
        destination: 42,
        kind: DroneCanTransferKind.request,
        payload: request.toPayload(),
      ),
    );
    expect(detail.status, DroneCanDecodeStatus.decoded);
    expect(
      detail.fields.firstWhere((f) => f.name == 'name').value,
      'engine.name',
    );
    final value = detail.fields.firstWhere((f) => f.name == 'value');
    expect(value.children.map((f) => f.value), ['string', 'Motor']);
    final empty = decodeDroneCanMessage(
      messageTestTransfer(
        id: 1,
        destination: 42,
        kind: DroneCanTransferKind.request,
        payload: Uint8List(0),
      ),
    );
    expect(empty.status, DroneCanDecodeStatus.decoded);
    expect(empty.fields, isEmpty);
  });
  test('request and response directions decode independently, unknown and malformed stay explicit', () {
    final request = decodeDroneCanMessage(
      messageTestTransfer(
        id: 48,
        destination: 99,
        kind: DroneCanTransferKind.request,
        payload: const FileReadRequest(
          offset: 1024,
          path: 'firmware.bin',
        ).toPayload(),
      ),
    );
    expect(request.fields.map((f) => f.value), [1024, 'firmware.bin']);
    final response = decodeDroneCanMessage(
      messageTestTransfer(
        id: 48,
        destination: 7,
        kind: DroneCanTransferKind.response,
        payload: const FileReadResponse(error: 0, data: [1, 2, 3]).toPayload(),
      ),
    );
    expect(response.fields.map((f) => f.value), [0, '01 02 03']);
    expect(
      decodeDroneCanMessage(messageTestTransfer(id: 60000)).status,
      DroneCanDecodeStatus.unknown,
    );
    expect(
      decodeDroneCanMessage(
        messageTestTransfer(id: 1120, payload: Uint8List(1)),
      ).status,
      DroneCanDecodeStatus.invalid,
    );
  });
  test('StaticPressure detail includes transmitted variance', () {
    final p = Uint8List(6);
    ByteData.sublistView(p)
      ..setFloat32(0, 101325, Endian.little)
      ..setUint16(4, 0x4200, Endian.little);
    final t = DroneCanTransfer(
      receivedAt: DateTime(2026),
      sourceNodeId: 7,
      destinationNodeId: null,
      dataTypeId: 1028,
      kind: DroneCanTransferKind.broadcast,
      transferId: 0,
      priority: 16,
      payload: p,
      integrity: DroneCanTransferIntegrity.singleFrame,
    );
    final detail = decodeDroneCanMessage(t);
    expect(detail.status, DroneCanDecodeStatus.decoded);
    expect(detail.fields.map((f) => f.name), [
      'static_pressure',
      'static_pressure_variance',
    ]);
    expect(detail.fields.last.value, 3);
    expect(detail.fields.last.unit, 'Pa²');
  });

  for (final withEcef in [false, true]) {
    test(
      'Fix2 retains all wire fields and 36 covariance entries, ECEF=$withEcef',
      () {
        final w = wire.BitWriter(Uint8List(250));
        w.writeUint(123456, 56);
        w.writeUint(654321, 56);
        w.writeUint(2, 3);
        w.skip(13);
        w.writeUint(27, 8);
        w.writeInt(-1734567890, 37);
        w.writeInt(4812345678, 37);
        w.writeInt(123456, 27);
        w.writeInt(-3210, 27);
        for (final v in [1.0, 2.0, -3.0]) {
          w.writeFloat32(v);
        }
        w.writeUint(17, 6);
        w.writeUint(3, 2);
        w.writeUint(2, 4);
        w.writeUint(1, 6);
        w.writeUint(36, 6);
        for (var i = 0; i < 36; i++) {
          w.writeUint(0x4200, 16);
        }
        w.writeUint(0x3c00, 16);
        if (withEcef) {
          for (final v in [4.0, 5.0, -6.0]) {
            w.writeFloat32(v);
          }
          for (final v in [12345678901, -12345678901, 1000]) {
            w.writeInt(v, 36);
          }
          w.skip(6);
          w.writeUint(36, 6);
          for (var i = 0; i < 36; i++) {
            w.writeUint(0x4000, 16);
          }
        }
        final detail = decodeDroneCanMessage(
          messageTestTransfer(id: 1063, payload: w.toPayload()),
        );
        expect(detail.status, DroneCanDecodeStatus.decoded);
        final fields = {for (final f in detail.fields) f.name: f.value};
        expect(fields['longitude_deg_1e8'], -1734567890);
        expect(fields['latitude_deg_1e8'], 4812345678);
        expect(fields['height_ellipsoid_mm'], 123456);
        expect(fields['height_msl_mm'], -3210);
        expect(fields['ned_velocity[2]'], -3);
        expect(
          fields.keys.where((k) => k.startsWith('covariance[')),
          hasLength(36),
        );
        expect(fields['covariance[35]'], 3);
        expect(fields['pdop'], 1);
        if (withEcef) {
          expect(fields['ecef_position_velocity[0].velocity_xyz[2]'], -6);
          expect(
            fields['ecef_position_velocity[0].position_xyz_mm[1]'],
            -12345678901,
          );
          expect(fields['ecef_position_velocity[0].covariance[35]'], 2);
        } else {
          expect(fields.keys.where((k) => k.startsWith('ecef_')), isEmpty);
        }
        final truncated = w.toPayload().sublist(0, 49);
        expect(
          decodeDroneCanMessage(
            messageTestTransfer(
              id: 1063,
              payload: Uint8List.fromList(truncated),
            ),
          ).status,
          DroneCanDecodeStatus.invalid,
        );
      },
    );
  }
  test(
    '1120 diagnostics reject incomplete and oversized cylinders in both tools',
    () {
      for (final length in [0, 34, 36, 44, 46, 194, 196, 205]) {
        final payload = Uint8List(length);
        expect(
          decodeDroneCanMessage(messageTestTransfer(id: 1120, payload: payload))
              .status,
          DroneCanDecodeStatus.invalid,
          reason: '$length bytes',
        );
        expect(
          decodeDroneCanGraphFrame(
            DroneCanBroadcast(
              receivedAt: DateTime(2026),
              nodeId: 7,
              dataTypeId: 1120,
              payload: payload,
            ),
          ),
          isNull,
        );
      }
      for (final count in [0, 1, 16]) {
        final detail = decodeDroneCanMessage(
          messageTestTransfer(id: 1120, payload: Uint8List(35 + 10 * count)),
        );
        expect(detail.status, DroneCanDecodeStatus.decoded);
        expect(
          detail.fields.where((f) => f.name.startsWith('cylinders[')),
          hasLength(count),
        );
      }
    },
  );
  test('NodeStatus and nested GetNodeInfo status preserve all mode bits', () {
    const modeNames = [
      'operational',
      'initialization',
      'maintenance',
      'softwareUpdate',
      'unknown',
      'unknown',
      'unknown',
      'offline',
    ];
    for (var mode = 0; mode < 8; mode++) {
      final payload = Uint8List(7)..[4] = (2 << 6) | (mode << 3) | 5;
      final detail = decodeDroneCanMessage(
        messageTestTransfer(payload: payload),
      );
      expect(detail.status, DroneCanDecodeStatus.decoded);
      expect(
        detail.fields.firstWhere((f) => f.name == 'mode').value,
        '$mode (${modeNames[mode]})',
      );
      expect(
        detail.fields.firstWhere((f) => f.name == 'health').value,
        '2 (error)',
      );
      expect(detail.fields.firstWhere((f) => f.name == 'sub_mode').value, 5);
      final frame = decodeDroneCanGraphFrame(
        DroneCanBroadcast(
          receivedAt: DateTime(2026),
          nodeId: 7,
          dataTypeId: 341,
          payload: payload,
        ),
      )!;
      expect(frame.values.firstWhere((f) => f.name == 'mode').value, mode);
      final infoPayload = Uint8List(41)..setRange(0, 7, payload);
      final info = decodeDroneCanMessage(
        messageTestTransfer(
          id: 1,
          destination: 7,
          kind: DroneCanTransferKind.response,
          payload: infoPayload,
        ),
      );
      expect(info.status, DroneCanDecodeStatus.decoded);
      final status = info.fields.firstWhere((f) => f.name == 'status');
      expect(
        status.children.firstWhere((f) => f.name == 'mode').value,
        '$mode (${modeNames[mode]})',
      );
    }
  });
}

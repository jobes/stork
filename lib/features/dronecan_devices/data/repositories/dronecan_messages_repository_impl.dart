import 'dart:convert';

import '../../../../core/models/dronecan_transfer.dart';
import '../../../../core/native/dronecan_types.dart';
import '../../../../core/services/cannelloni_service_io.dart';
import '../../../../core/services/dronecan_type_catalog.dart';
import '../../domain/models/dronecan_message_log.dart';
import '../../domain/repositories/dronecan_messages_repository.dart';
import '../../../../core/native/dronecan/dronecan_broadcast_decoder.dart';

class DroneCanMessagesRepositoryImpl implements DroneCanMessagesRepository {
  const DroneCanMessagesRepositoryImpl(this.service);
  final CannelloniService service;
  @override
  Stream<DroneCanTransfer> watch() => service.transferEvents;
  @override
  String? nameOf(DroneCanTransfer t) =>
      droneCanType(t.dataTypeId, t.kind)?.name;
  @override
  DroneCanMessageDetails decode(DroneCanTransfer t) => decodeDroneCanMessage(t);
}

String droneCanHex(Iterable<int> bytes) =>
    bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join(' ');

DroneCanMessageDetails decodeDroneCanMessage(DroneCanTransfer t) {
  if (t.integrity == DroneCanTransferIntegrity.invalid) {
    return const DroneCanMessageDetails(DroneCanDecodeStatus.invalid);
  }
  if (droneCanType(t.dataTypeId, t.kind) == null) {
    return const DroneCanMessageDetails(DroneCanDecodeStatus.unknown);
  }
  // Existing decoders implement classic-CAN tail-array optimization. Do not
  // silently decode a CAN-FD dynamic array using a different wire layout.
  if (t.canFd) return const DroneCanMessageDetails(DroneCanDecodeStatus.canFd);
  final p = t.payload;
  final fields = <DroneCanMessageField>[];
  void add(String name, Object? value, [String unit = '']) =>
      fields.add(DroneCanMessageField(name, value, unit: unit));
  void group(String name, List<DroneCanMessageField> children) =>
      fields.add(DroneCanMessageField(name, null, children: children));
  try {
    if (t.kind == DroneCanTransferKind.broadcast) {
      final values = decodeDroneCanBroadcastFields(t.dataTypeId, p);
      final cylinders = <String, List<DroneCanMessageField>>{};
      for (final v in values) {
        final dot = v.name.indexOf('.');
        final field = DroneCanMessageField(
          v.name.startsWith('cylinders[') ? v.name.substring(dot + 1) : v.name,
          t.dataTypeId == NodeStatus.messageId && v.name == 'health'
              ? '${v.value} (${NodeHealth.fromInt(v.value as int).name})'
              : t.dataTypeId == NodeStatus.messageId && v.name == 'mode'
              ? _modeLabel(v.value as int)
              : v.value,
          unit: v.unit,
        );
        if (v.name.startsWith('cylinders[')) {
          (cylinders[v.name.substring(0, dot)] ??= []).add(field);
        } else {
          fields.add(field);
        }
      }
      for (final c in cylinders.entries) {
        group(c.key, c.value);
      }
    } else if (t.kind == DroneCanTransferKind.request) {
      final reader = BitReader(p);
      switch (t.dataTypeId) {
        case 1:
          if (p.isNotEmpty) {
            throw const FormatException('Non-empty GetNodeInfo request');
          }
        case 4:
          if (p.isNotEmpty) {
            throw const FormatException('Non-empty GetTransportStats request');
          }
        case 5:
          add('magic_number', '0x${reader.readUint(40).toRadixString(16)}');
        case 10:
          add('opcode', reader.readUint(8));
          add('argument', reader.readInt(48));
        case 11:
          add('index', reader.readUint(13));
          group('value', _value(reader));
          add(
            'name',
            decodeTailString(
              p,
              reader.bitOffset,
              maxLength: paramMaxNameLength,
            ),
          );
        case 40:
          add('source_node_id', reader.readUint(8));
          add(
            'image_file_remote_path',
            decodeTailString(p, reader.bitOffset, maxLength: filePathMaxLength),
          );
        case 48:
          final m = FileReadRequest.fromPayload(p);
          add('offset', m.offset);
          add('path', m.path);
        case 221:
          add('radio_instance', reader.readUint(2));
          add('action', reader.readUint(4));
          add('level', reader.readUint(7));
          add('index', reader.readUint(3));
          add('frequency_khz', reader.readUint(18), 'kHz');
          add(
            'frequency_name',
            decodeTailString(p, reader.bitOffset, maxLength: 20),
          );
      }
    } else {
      switch (t.dataTypeId) {
        case 1:
          final m = GetNodeInfoResponse.fromPayload(p);
          group('status', [
            DroneCanMessageField('uptime_sec', m.status.uptimeSec, unit: 's'),
            DroneCanMessageField('health', m.status.health.name),
            DroneCanMessageField('mode', _modeLabel((p[4] >> 3) & 7)),
            DroneCanMessageField('sub_mode', p[4] & 7),
            DroneCanMessageField(
              'vendor_specific_status_code',
              m.status.vendorSpecificStatusCode,
            ),
          ]);
          group('software_version', [
            DroneCanMessageField('major', m.swMajor),
            DroneCanMessageField('minor', m.swMinor),
            DroneCanMessageField('optional_field_flags', m.optionalFieldFlags),
            DroneCanMessageField(
              'vcs_commit',
              '0x${m.vcsCommit.toRadixString(16)}',
            ),
            DroneCanMessageField(
              'image_crc',
              '0x${m.imageCrc.toRadixString(16)}',
            ),
          ]);
          group('hardware_version', [
            DroneCanMessageField('major', m.hwMajor),
            DroneCanMessageField('minor', m.hwMinor),
            DroneCanMessageField('unique_id', droneCanHex(m.uniqueId)),
            DroneCanMessageField(
              'certificate_of_authenticity',
              droneCanHex(m.certificateOfAuthenticity),
            ),
          ]);
          add('name', utf8.decode(m.name, allowMalformed: true));
        case 4:
          final m = GetTransportStatsResponse.fromPayload(p);
          add('transfers_tx', m.transfersTx);
          add('transfers_rx', m.transfersRx);
          add('transfer_errors', m.transferErrors);
          for (var i = 0; i < m.canIfaceStats.length; i++) {
            final c = m.canIfaceStats[i];
            group('can_iface_stats[$i]', [
              DroneCanMessageField('frames_tx', c.framesTx),
              DroneCanMessageField('frames_rx', c.framesRx),
              DroneCanMessageField('errors', c.errors),
            ]);
          }
        case 5:
          add('ok', RestartNodeResponse.fromPayload(p).ok);
        case 10:
          final m = ExecuteOpcodeResponse.fromPayload(p);
          add('argument', m.argument);
          add('ok', m.ok);
        case 11:
          final m = GetSetResponse.fromPayload(p);
          add('name', m.name);
          group('value', _param(m.value));
          group('default_value', _param(m.defaultValue));
          add('min_value', m.minValue?.value);
          add('max_value', m.maxValue?.value);
        case 40:
          final m = BeginFirmwareUpdateResponse.fromPayload(p);
          add('error', m.error);
          add('optional_error_message', m.optionalErrorMessage);
        case 48:
          final m = FileReadResponse.fromPayload(p);
          add('error', m.error);
          add('data', droneCanHex(m.data));
        case 221:
          add('status', VhfRadioControlResponse.fromPayload(p).status);
      }
    }
    return DroneCanMessageDetails(DroneCanDecodeStatus.decoded, fields);
  } on FormatException {
    return const DroneCanMessageDetails(DroneCanDecodeStatus.invalid);
  } on RangeError {
    return const DroneCanMessageDetails(DroneCanDecodeStatus.invalid);
  } on ArgumentError {
    return const DroneCanMessageDetails(DroneCanDecodeStatus.invalid);
  }
}

String _modeLabel(int mode) {
  final name = NodeMode.values
      .where((value) => value.value == mode)
      .firstOrNull
      ?.name;
  return '$mode (${name ?? 'unknown'})';
}

List<DroneCanMessageField> _param(ParamValue? v) => [
  DroneCanMessageField('type', v?.type.name ?? 'empty'),
  if (v != null && !v.isEmpty)
    DroneCanMessageField(
      'value',
      v.integerValue ?? v.realValue ?? v.booleanValue ?? v.stringValue,
    ),
];
List<DroneCanMessageField> _value(BitReader reader) {
  final tag = reader.readUint(3);
  final value = switch (tag) {
    0 => const ParamValue.empty(),
    1 => ParamValue.integer(reader.readInt(64)),
    2 => ParamValue.real(reader.readFloat32()),
    3 => ParamValue.boolean(reader.readUint(8) != 0),
    4 => _stringValue(reader),
    _ => throw const FormatException('Invalid parameter union tag'),
  };
  return _param(value);
}

ParamValue _stringValue(BitReader reader) {
  final length = reader.readUint(8);
  if (length > paramMaxStringLength) {
    throw const FormatException('Parameter too long');
  }
  return ParamValue.string(
    utf8.decode(
      List.generate(length, (_) => reader.readUint(8)),
      allowMalformed: true,
    ),
  );
}

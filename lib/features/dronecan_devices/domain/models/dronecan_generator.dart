import '../../../../core/models/dronecan_transfer.dart';
import '../../../../core/native/dronecan/dronecan_type_catalog.dart';

import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dronecan_generator.freezed.dart';

enum DroneCanMessageTemplate {
  engineRpm(20120),
  engineStatus(1120),
  airspeed(1021),
  fuel(1129),
  custom(null);

  const DroneCanMessageTemplate(this.id);
  String get typeName =>
      id == null ? '' : droneCanType(id!, DroneCanTransferKind.broadcast)!.name;
  final int? id;
  static const maxCylinders = 16;
  static const engineFields = [
    'state',
    'flags',
    'engine_speed_rpm',
    'engine_load_percent',
    'throttle_position_percent',
    'ecu_index',
    'spark_plug_usage',
    'cylinder_count',
  ];
  static const engineSensorFields = [
    'spark_dwell_time_ms',
    'atmospheric_pressure_kpa',
    'intake_manifold_pressure_kpa',
    'intake_manifold_temperature',
    'coolant_temperature',
    'oil_pressure',
    'oil_temperature',
    'fuel_pressure',
    'fuel_consumption_rate_cm3pm',
    'estimated_consumed_fuel_volume_cm3',
  ];

  static Map<String, String> cylinderDefaults(int number) => {
    'cht_$number': '150',
    'egt_$number': '',
    'ignition_timing_deg_$number': '',
    'injection_time_ms_$number': '',
    'lambda_coefficient_$number': '',
  };

  Map<String, String> get defaults => switch (this) {
    engineRpm => {
      'engine_speed_rpm': '2500',
      'engine_load_percent': '40',
      'throttle_position_percent': '35',
      'ecu_index': '0',
      'state': '2',
    },
    engineStatus => {
      'state': '2',
      'flags': '8',
      'engine_speed_rpm': '2500',
      'engine_load_percent': '40',
      'throttle_position_percent': '35',
      'ecu_index': '0',
      'spark_plug_usage': '0',
      'cylinder_count': '2',
      for (final field in engineSensorFields) field: '',
      ...cylinderDefaults(1),
      ...cylinderDefaults(2),
    },
    airspeed => {
      'indicated_airspeed': '25',
      'indicated_airspeed_variance': '0',
    },
    fuel => {
      'available_fuel_volume_percent': '50',
      'available_fuel_volume_cm3': '20000',
      'fuel_consumption_rate_cm3pm': '100',
      'fuel_temperature': '293.15',
      'fuel_tank_id': '0',
    },
    custom => {'id': '', 'signature': '', 'payload': ''},
  };

  List<String> fields(Map<String, String> values) {
    if (this != engineStatus) return defaults.keys.toList();
    final count = (int.tryParse(values['cylinder_count'] ?? '') ?? 2).clamp(
      0,
      maxCylinders,
    );
    return [
      ...engineFields,
      ...engineSensorFields,
      for (var cylinder = 1; cylinder <= count; cylinder++)
        ...cylinderDefaults(cylinder).keys,
    ];
  }
}

enum DroneCanGeneratorStopReason { user, disconnected, background, failed }

@freezed
abstract class DroneCanGeneratorMessageState
    with _$DroneCanGeneratorMessageState {
  const factory DroneCanGeneratorMessageState({
    required int id,
    @Default(DroneCanMessageTemplate.engineRpm)
    DroneCanMessageTemplate template,
    @Default(<String, String>{}) Map<String, String> values,
    @Default('500') String interval,
    @Default(false) bool running,
    @Default(false) bool unappliedChanges,
    @Default(0) int sentCount,
    DateTime? lastSentAt,
    DroneCanGeneratorStopReason? stopReason,
  }) = _DroneCanGeneratorMessageState;
}

@freezed
abstract class DroneCanGeneratorState with _$DroneCanGeneratorState {
  const DroneCanGeneratorState._();

  const factory DroneCanGeneratorState({
    required List<DroneCanGeneratorMessageState> messages,
    required int selectedId,
    DroneCanGeneratorStopReason? notice,
  }) = _DroneCanGeneratorState;

  DroneCanGeneratorMessageState get selected =>
      messages.firstWhere((message) => message.id == selectedId);

  int get runningCount => messages.where((message) => message.running).length;
}

/// A complete immutable broadcast, independent of the native transport.
class DroneCanGeneratedMessage {
  DroneCanGeneratedMessage({
    required this.id,
    required this.signature,
    required List<int> payload,
  }) : payload = Uint8List.fromList(payload).asUnmodifiableView();

  final int id;
  final int signature;
  final Uint8List payload;
}

class DroneCanGeneratorConnection {
  const DroneCanGeneratorConnection({this.nodeId, this.gateway});

  final int? nodeId;
  final String? gateway;
  bool get ready => nodeId != null && nodeId! > 0;
}

/// Validation failures identify the field, leaving wording to presentation.
class DroneCanGeneratorValidation implements Exception {
  const DroneCanGeneratorValidation(this.field);
  final String field;
}

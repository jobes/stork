import '../../models/dronecan_transfer.dart';
import '../dronecan_types.dart';
import 'file_management.dart';

/// Shared DSDL identity for native acceptance and diagnostic projections.
class DroneCanTypeInfo {
  const DroneCanTypeInfo(
    this.name,
    this.signature, {
    this.graphName,
    this.instanceField,
    this.instanceLabel,
    this.instanceOffset = 0,
    this.acceptRequest = false,
    this.acceptResponse = true,
  });
  final String name;
  final int signature;
  final String? graphName, instanceField, instanceLabel;
  final int instanceOffset;
  final bool acceptRequest, acceptResponse;
}

DroneCanTypeInfo? droneCanType(int id, DroneCanTransferKind kind) =>
    (kind == DroneCanTransferKind.broadcast ? _broadcasts : _services)[id];

const _broadcasts = <int, DroneCanTypeInfo>{
  DynamicNodeIdAllocation.messageId: DroneCanTypeInfo(
    'uavcan.protocol.dynamic_node_id.Allocation',
    DynamicNodeIdAllocation.messageSignature,
  ),
  NodeStatus.messageId: DroneCanTypeInfo(
    'uavcan.protocol.NodeStatus',
    NodeStatus.messageSignature,
    graphName: 'NodeStatus',
  ),
  StaticPressure.messageId: DroneCanTypeInfo(
    'uavcan.equipment.air_data.StaticPressure',
    StaticPressure.messageSignature,
    graphName: 'StaticPressure',
  ),
  Fix2.messageId: DroneCanTypeInfo(
    'uavcan.equipment.gnss.Fix2',
    Fix2.messageSignature,
    graphName: 'Fix2',
  ),
  IceStatus.messageId: DroneCanTypeInfo(
    'uavcan.equipment.ice.reciprocating.Status',
    IceStatus.messageSignature,
    graphName: 'Engine status',
    instanceField: 'ecu_index',
    instanceLabel: 'ECU',
  ),
  FuelTankStatus.messageId: DroneCanTypeInfo(
    'uavcan.equipment.ice.FuelTankStatus',
    FuelTankStatus.messageSignature,
    graphName: 'FuelTankStatus',
    instanceField: 'fuel_tank_id',
    instanceLabel: 'Tank',
  ),
  StorkEngineRpm.messageId: DroneCanTypeInfo(
    'stork.equipment.ice.EngineRPM',
    StorkEngineRpm.messageSignature,
    graphName: 'EngineRPM',
    instanceField: 'ecu_index',
    instanceLabel: 'ECU',
  ),
  IndicatedAirspeed.messageId: DroneCanTypeInfo(
    'uavcan.equipment.air_data.IndicatedAirspeed',
    IndicatedAirspeed.messageSignature,
    graphName: 'IndicatedAirspeed',
  ),
  VhfRadioFullStatus.messageId: DroneCanTypeInfo(
    'stork.equipment.vhf_radio.FullStatus',
    VhfRadioFullStatus.messageSignature,
    graphName: 'Radio FullStatus',
    instanceField: 'radio_instance',
    instanceLabel: 'COM',
    instanceOffset: 1,
  ),
  VhfRadioFastStatus.messageId: DroneCanTypeInfo(
    'stork.equipment.vhf_radio.FastStatus',
    VhfRadioFastStatus.messageSignature,
    graphName: 'Radio FastStatus',
    instanceField: 'radio_instance',
    instanceLabel: 'COM',
    instanceOffset: 1,
  ),
};

const _services = <int, DroneCanTypeInfo>{
  GetNodeInfoResponse.messageId: DroneCanTypeInfo(
    'uavcan.protocol.GetNodeInfo',
    GetNodeInfoResponse.messageSignature,
    acceptRequest: true,
  ),
  GetTransportStats.messageId: DroneCanTypeInfo(
    'uavcan.protocol.GetTransportStats',
    GetTransportStats.messageSignature,
  ),
  RestartNode.messageId: DroneCanTypeInfo(
    'uavcan.protocol.RestartNode',
    RestartNode.messageSignature,
  ),
  ExecuteOpcodeRequest.messageId: DroneCanTypeInfo(
    'uavcan.protocol.param.ExecuteOpcode',
    ExecuteOpcodeRequest.messageSignature,
  ),
  GetSetRequest.messageId: DroneCanTypeInfo(
    'uavcan.protocol.param.GetSet',
    GetSetRequest.messageSignature,
  ),
  BeginFirmwareUpdateRequest.messageId: DroneCanTypeInfo(
    'uavcan.protocol.file.BeginFirmwareUpdate',
    BeginFirmwareUpdateRequest.messageSignature,
  ),
  fileGetInfoId: DroneCanTypeInfo(
    'uavcan.protocol.file.GetInfo',
    fileGetInfoSignature,
  ),
  fileDirectoryId: DroneCanTypeInfo(
    'uavcan.protocol.file.GetDirectoryEntryInfo',
    fileDirectorySignature,
  ),
  fileDeleteId: DroneCanTypeInfo(
    'uavcan.protocol.file.Delete',
    fileDeleteSignature,
  ),
  FileReadRequest.messageId: DroneCanTypeInfo(
    'uavcan.protocol.file.Read',
    FileReadRequest.messageSignature,
    acceptRequest: true,
  ),
  fileWriteId: DroneCanTypeInfo(
    'uavcan.protocol.file.Write',
    fileWriteSignature,
  ),
  VhfRadioControlResponse.messageId: DroneCanTypeInfo(
    'stork.equipment.vhf_radio.Control',
    VhfRadioControlResponse.messageSignature,
  ),
};

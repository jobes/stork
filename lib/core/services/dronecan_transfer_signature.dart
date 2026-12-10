import '../models/dronecan_transfer.dart';
import '../native/canard_bindings.dart';
import '../native/dronecan/dronecan_type_catalog.dart';

/// Native address/type acceptance remains separate from the passive log, which
/// can inspect any known service direction without serving it locally.
int? droneCanSignatureForTransfer(
  int dataTypeId,
  CanardTransferType transferType,
) {
  final kind = switch (transferType) {
    CanardTransferType.broadcast => DroneCanTransferKind.broadcast,
    CanardTransferType.request => DroneCanTransferKind.request,
    CanardTransferType.response => DroneCanTransferKind.response,
  };
  final type = droneCanType(dataTypeId, kind);
  if (kind == DroneCanTransferKind.request && type?.acceptRequest != true) {
    return null;
  }
  if (kind == DroneCanTransferKind.response && type?.acceptResponse != true) {
    return null;
  }
  return type?.signature;
}

import '../../../../core/models/dronecan_transfer.dart';
import '../models/dronecan_message_log.dart';

abstract interface class DroneCanMessagesRepository {
  Stream<DroneCanTransfer> watch();
  String? nameOf(DroneCanTransfer transfer);
  DroneCanMessageDetails decode(DroneCanTransfer transfer);
}

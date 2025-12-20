import 'package:hive/hive.dart';

part 'appointment.g.dart';

@HiveType(typeId: 1)
class Appointment extends HiveObject {
  @HiveField(0)
  String doctorName;

  @HiveField(1)
  DateTime dateTime;

  @HiveField(2)
  String reason;

  @HiveField(3)
  String status; // "Scheduled" or "Cancelled"

  @HiveField(4)
  String patientUsername;

  Appointment(this.doctorName, this.dateTime, this.reason, this.status, this.patientUsername);
}
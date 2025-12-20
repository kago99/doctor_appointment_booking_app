import 'package:hive/hive.dart';

part 'doctor.g.dart';

@HiveType(typeId: 0)
class Doctor extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String specialization;

  @HiveField(2)
  int fee;

  @HiveField(3)
  String availability;

  Doctor(this.name, this.specialization, this.fee, this.availability);
}
import 'package:hive_flutter/hive_flutter.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';
import '../models/user.dart';

class HiveSetup {
  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(DoctorAdapter());
    Hive.registerAdapter(AppointmentAdapter());
    Hive.registerAdapter(UserAdapter());

    await Hive.openBox<Doctor>('doctors');
    await Hive.openBox<Appointment>('appointments');
    await Hive.openBox<User>('users');

    final doctorsBox = Hive.box<Doctor>('doctors');
    final usersBox = Hive.box<User>('users');

    if (doctorsBox.isEmpty) {
      doctorsBox.addAll([
        Doctor('Dr. Sarah Omondi', 'Cardiologist', 2000, 'Mon-Fri, 9AM-5PM'),
        Doctor('Dr. John Kamau', 'General Practitioner', 500, 'Mon-Sat, 8AM-6PM'),
        Doctor('Dr. Mary Wanjiku', 'Pediatrician', 1500, 'Tue-Sat, 10AM-4PM'),
        Doctor('Dr. Peter Otieno', 'Dermatologist', 1200, 'Mon-Fri, 9AM-3PM'),
        Doctor('Dr. Grace Akinyi', 'General Practitioner', 800, 'Mon-Fri, 8AM-5PM'),
      ]);
    }

    if (usersBox.isEmpty) {
      usersBox.addAll([
        User('patient1', 'pass123'),
        User('patient2', 'pass123'),
      ]);
    }
  }
}
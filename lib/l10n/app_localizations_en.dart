// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Doctor Booking App';

  @override
  String get login => 'Login';

  @override
  String get username => 'Username';

  @override
  String get password => 'Password';

  @override
  String get loginError => 'Invalid username or password';

  @override
  String get logout => 'Logout';

  @override
  String get doctors => 'Doctors';

  @override
  String get bookAppointment => 'Book Appointment';

  @override
  String get myAppointments => 'My Appointments';

  @override
  String get searchDoctors => 'Search doctors...';

  @override
  String get specialization => 'Specialization';

  @override
  String get fee => 'Fee (KES)';

  @override
  String get availability => 'Availability';

  @override
  String get noDoctors => 'No doctors found';

  @override
  String get selectDoctor => 'Select Doctor';

  @override
  String get selectDate => 'Select Date';

  @override
  String get selectTime => 'Select Time Slot';

  @override
  String get reason => 'Reason for consultation';

  @override
  String get book => 'Book';

  @override
  String get bookingSuccess => 'Appointment booked successfully!';

  @override
  String get appointmentCancelled => 'Appointment cancelled';

  @override
  String get status => 'Status';

  @override
  String get scheduled => 'Scheduled';

  @override
  String get cancelled => 'Cancelled';

  @override
  String get cancelAppointment => 'Cancel Appointment';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get swahili => 'Swahili';
}

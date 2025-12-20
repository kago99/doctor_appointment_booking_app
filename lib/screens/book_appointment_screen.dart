import 'package:doctor_appointment_booking_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import '../models/doctor.dart';
import '../models/appointment.dart';
import '../providers/auth_provider.dart';

class BookAppointmentScreen extends StatefulWidget {
  const BookAppointmentScreen({super.key});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  Doctor? _selectedDoctor;
  DateTime? _selectedDate;
  String _selectedTime = '09:00 AM';
  final _reasonController = TextEditingController();

  final List<String> _timeSlots = [
    '09:00 AM', '10:00 AM', '11:00 AM', '02:00 PM', '03:00 PM', '04:00 PM'
  ];

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final auth = Provider.of<AuthProvider>(context);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(loc.selectDoctor, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            ValueListenableBuilder(
              valueListenable: Hive.box<Doctor>('doctors').listenable(),
              builder: (context, box, _) {
                return DropdownButton<Doctor>(
                  isExpanded: true,
                  hint: const Text('Choose a doctor'),
                  value: _selectedDoctor,
                  items: box.values.map((doctor) {
                    return DropdownMenuItem(
                      value: doctor,
                      child: Text(doctor.name),
                    );
                  }).toList(),
                  onChanged: (doctor) => setState(() => _selectedDoctor = doctor),
                );
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 90)),
                );
                if (date != null) setState(() => _selectedDate = date);
              },
              child: Text(_selectedDate == null
                  ? loc.selectDate
                  : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'),
            ),
            const SizedBox(height: 16),
            Text(loc.selectTime),
            DropdownButton<String>(
              isExpanded: true,
              value: _selectedTime,
              items: _timeSlots.map((time) {
                return DropdownMenuItem(value: time, child: Text(time));
              }).toList(),
              onChanged: (time) => setState(() => _selectedTime = time!),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _reasonController,
              decoration: InputDecoration(labelText: loc.reason),
              maxLines: 3,
            ),
            const SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                onPressed: _selectedDoctor == null || _selectedDate == null
                    ? null
                    : () {
                        final appointment = Appointment(
                          _selectedDoctor!.name,
                          DateTime(
                            _selectedDate!.year,
                            _selectedDate!.month,
                            _selectedDate!.day,
                            int.parse(_selectedTime.split(':')[0]) + (_selectedTime.contains('PM') ? 12 : 0),
                          ),
                          _reasonController.text,
                          'Scheduled',
                          auth.username!,
                        );
                        Hive.box<Appointment>('appointments').add(appointment);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(loc.bookingSuccess)),
                        );
                        _reasonController.clear();
                        setState(() {
                          _selectedDoctor = null;
                          _selectedDate = null;
                        });
                      },
                child: Text(loc.book),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:doctor_appointment_booking_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import '../models/appointment.dart';
import '../providers/auth_provider.dart';

class MyAppointmentsScreen extends StatelessWidget {
  const MyAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final username = Provider.of<AuthProvider>(context).username!;

    return ValueListenableBuilder(
      valueListenable: Hive.box<Appointment>('appointments').listenable(),
      builder: (context, Box<Appointment> box, _) {
        final myAppointments = box.values
            .where((appt) => appt.patientUsername == username)
            .toList()
          ..sort((a, b) => b.dateTime.compareTo(a.dateTime));

        if (myAppointments.isEmpty) {
          return Center(child: Text('No appointments yet'));
        }

        return ListView.builder(
          itemCount: myAppointments.length,
          itemBuilder: (context, index) {
            final appt = myAppointments[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: ListTile(
                title: Text(appt.doctorName),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${appt.dateTime.day}/${appt.dateTime.month}/${appt.dateTime.year} ${appt.dateTime.hour}:${appt.dateTime.minute.toString().padLeft(2, '0')}'),
                    Text('Reason: ${appt.reason}'),
                    Text('${loc.status}: ${appt.status == 'Scheduled' ? loc.scheduled : loc.cancelled}',
                        style: TextStyle(
                          color: appt.status == 'Scheduled' ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        )),
                  ],
                ),
                trailing: appt.status == 'Scheduled'
                    ? IconButton(
                        icon: const Icon(Icons.cancel, color: Colors.red),
                        onPressed: () {
                          appt.status = 'Cancelled';
                          appt.save();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(loc.appointmentCancelled)),
                          );
                        },
                      )
                    : null,
              ),
            );
          },
        );
      },
    );
  }
}
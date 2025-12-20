import 'package:doctor_appointment_booking_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/doctor.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  String _searchQuery = '';
  String _filterSpecialization = 'All';

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: (value) => setState(() => _searchQuery = value.toLowerCase()),
            decoration: InputDecoration(
              labelText: loc.searchDoctors,
              prefixIcon: const Icon(Icons.search),
              border: const OutlineInputBorder(),
            ),
          ),
        ),
        ValueListenableBuilder(
          valueListenable: Hive.box<Doctor>('doctors').listenable(),
          builder: (context, Box<Doctor> box, _) {
            var doctors = box.values.toList();

            // Filter by specialization
            if (_filterSpecialization != 'All') {
              doctors = doctors.where((d) => d.specialization == _filterSpecialization).toList();
            }

            // Search filter
            if (_searchQuery.isNotEmpty) {
              doctors = doctors
                  .where((d) => d.name.toLowerCase().contains(_searchQuery) || d.specialization.toLowerCase().contains(_searchQuery))
                  .toList();
            }

            final specializations = ['All', ...box.values.map((d) => d.specialization).toSet()];

            return Expanded(
              child: Column(
                children: [
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: specializations.map((spec) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: FilterChip(
                            label: Text(spec),
                            selected: _filterSpecialization == spec,
                            onSelected: (selected) {
                              setState(() => _filterSpecialization = selected ? spec : 'All');
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  Expanded(
                    child: doctors.isEmpty
                        ? Center(child: Text(loc.noDoctors))
                        : ListView.builder(
                            itemCount: doctors.length,
                            itemBuilder: (context, index) {
                              final doctor = doctors[index];
                              return Card(
                                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                child: ListTile(
                                  title: Text(doctor.name),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('${loc.specialization}: ${doctor.specialization}'),
                                      Text('${loc.fee}: ${doctor.fee}'),
                                      Text('${loc.availability}: ${doctor.availability}'),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
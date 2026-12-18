import 'package:flutter/material.dart';
import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/appointment.dart';

class AppointmentsScreen extends StatefulWidget {
  const AppointmentsScreen({super.key});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

class _AppointmentsScreenState extends State<AppointmentsScreen> {
  late Future<List<Appointment>> _appointments;

  @override
  void initState() {
    super.initState();
    _appointments = ServiceScope.of(context).store.getAll();
  }

  void _reload() {
    setState(() {
      _appointments = ServiceScope.of(context).store.getAll();
    });
  }

  Future<void> _delete(int appointmentId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete booking?'),
        content: const Text('This appointment will be removed.'),
        actions: [
          TextButton(
            key: K.cancelDelete,
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          TextButton(
            key: K.confirmDelete,
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    await ServiceScope.of(context).store.delete(appointmentId);
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My appointments')),
      body: FutureBuilder<List<Appointment>>(
        future: _appointments,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }

          final appointments = snapshot.data ?? const <Appointment>[];
          if (appointments.isEmpty) {
            return const Center(
              child: Text('No bookings yet.', key: K.emptyAppointments),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: appointments.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final appointment = appointments[index];
              return Card(
                key: K.appointmentCard(appointment.id!),
                child: ListTile(
                  title: Text(
                    appointment.doctorName,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    '${appointment.patientName}\n'
                        '${appointment.date} at ${appointment.time}',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    key: K.appointmentDelete(appointment.id!),
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    onPressed: () => _delete(appointment.id!),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/doctor.dart';
import 'appointments_screen.dart';
import 'booking_screen.dart';
import 'login_screen.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  late Future<List<Doctor>> _doctors;

  @override
  void initState() {
    super.initState();
    // ServiceScope.of is safe to call here (see service_scope.dart).
    _doctors = ServiceScope.of(context).api.fetchDoctors();
  }

  void _retry() {
    setState(() {
      _doctors = ServiceScope.of(context).api.fetchDoctors();
    });
  }

  Future<void> _logout() async {
    await ServiceScope.of(context).auth.signOut();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
          (route) => false,
    );
  }

  void _openAppointments() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
    );
  }

  void _openBooking(Doctor doctor) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BookingScreen(
          doctorId: doctor.id,
          doctorName: doctor.name,
          city: doctor.city,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final email = ServiceScope.of(context).auth.currentEmail ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Doctors'),
        actions: [
          IconButton(
            key: K.openAppointments,
            icon: const Icon(Icons.calendar_month),
            tooltip: 'My appointments',
            onPressed: _openAppointments,
          ),
          IconButton(
            key: K.logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Log out',
            onPressed: _logout,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Hello, $email',
              key: K.greeting,
              style: theme.textTheme.titleMedium,
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Doctor>>(
              future: _doctors,
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.done) {
                  return const Center(
                    child: CircularProgressIndicator(key: K.doctorsLoading),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Could not load doctors: ${snapshot.error}',
                            key: K.doctorsError,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium
                                ?.copyWith(color: theme.colorScheme.error),
                          ),
                          const SizedBox(height: 16),
                          FilledButton(
                            onPressed: _retry,
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final doctors = snapshot.data ?? const <Doctor>[];
                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: doctors.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final doctor = doctors[index];
                    return Card(
                      key: K.doctorCard(doctor.id),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            doctor.name.isEmpty ? '?' : doctor.name[0],
                          ),
                        ),
                        title: Text(
                          doctor.name,
                          style: theme.textTheme.titleMedium,
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(doctor.city),
                            Text(doctor.phone),
                          ],
                        ),
                        isThreeLine: true,
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () => _openBooking(doctor),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

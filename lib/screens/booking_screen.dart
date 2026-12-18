import 'package:flutter/material.dart';
import 'appointments_screen.dart';
import '../contract/keys.dart';
import '../contract/service_scope.dart';
import '../models/appointment.dart';
import '../utils/validators.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key,
    required this.doctorId,
    required this.doctorName,
    required this.city,
  });

  final int doctorId;
  final String doctorName;
  final String city;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _date = TextEditingController();
  final _time = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _date.dispose();
    _time.dispose();
    super.dispose();
  }

  String _two(int n) => n.toString().padLeft(2, '0');

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );
    if (d != null) _date.text = '${d.year}-${_two(d.month)}-${_two(d.day)}';
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (t != null) _time.text = '${_two(t.hour)}:${_two(t.minute)}';
  }

  Future<void> _confirm() async {
    if (!_formKey.currentState!.validate()) return;

    final services = ServiceScope.of(context);
    await services.store.insert(Appointment(
      doctorId: widget.doctorId,
      doctorName: widget.doctorName,
      patientName: _name.text.trim(),
      phone: _phone.text.trim(),
      date: _date.text,
      time: _time.text,
      userEmail: services.auth.currentEmail ?? '',
    ));

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Booking saved')),
    );

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AppointmentsScreen()),
    );
  }

  InputDecoration _label(String text) =>
      InputDecoration(labelText: text, border: const OutlineInputBorder());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book appointment')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              key: K.bookingDoctorCard,
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
              child: ListTile(title: Text(widget.doctorName)
              , subtitle: Text(widget.city)),
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: K.patientName,
              controller: _name,
              decoration: _label('Patient name'),
              validator: validatePatientName,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: K.phone,
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: _label('Phone'),
              validator: validatePhone,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: K.date,
              controller: _date,
              readOnly: true,
              onTap: _pickDate,
              decoration: _label('Date'),
              validator: validateDate,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: K.time,
              controller: _time,
              readOnly: true,
              onTap: _pickTime,
              decoration: _label('Time'),
              validator: validateTime,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: FilledButton(
                key: K.confirm,
                onPressed: _confirm,
                child: const Text('Confirm booking'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
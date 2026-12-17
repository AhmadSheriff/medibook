class Appointment {
  const Appointment({
    this.id,
    required this.doctorId,
    required this.doctorName,
    required this.patientName,
    required this.phone,
    required this.date,
    required this.time,
    required this.userEmail,
  });

  final int? id;
  final int doctorId;
  final String doctorName;
  final String patientName;
  final String phone;
  final String date;
  final String time;
  final String userEmail;

  Map<String, Object?> toMap() {
    throw UnimplementedError('TODO: implement Appointment.toMap');
  }

  factory Appointment.fromMap(Map<String, Object?> map) {
    throw UnimplementedError('TODO: implement Appointment.fromMap');
  }
}

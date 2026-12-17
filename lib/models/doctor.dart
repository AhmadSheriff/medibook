class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.city,
    required this.phone,
  });

  final int id;
  final String name;
  final String city;
  final String phone;

  factory Doctor.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError('TODO: implement Doctor.fromJson');
  }
}

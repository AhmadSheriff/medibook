import 'package:http/http.dart' as http;

import '../contract/services.dart';
import '../models/doctor.dart';

class HttpDoctorApi implements DoctorApi {
  HttpDoctorApi({http.Client? client});

  @override
  Future<List<Doctor>> fetchDoctors() {
    throw UnimplementedError('TODO: implement fetchDoctors');
  }
}

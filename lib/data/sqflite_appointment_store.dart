import 'package:sqflite/sqflite.dart';

import '../contract/services.dart';
import '../models/appointment.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  SqfliteAppointmentStore({DatabaseFactory? factory, String? path});

  @override
  Future<int> insert(Appointment appointment) {
    throw UnimplementedError('TODO: implement insert');
  }

  @override
  Future<List<Appointment>> getAll() {
    throw UnimplementedError('TODO: implement getAll');
  }

  @override
  Future<void> delete(int id) {
    throw UnimplementedError('TODO: implement delete');
  }

  @override
  Future<void> close() {
    throw UnimplementedError('TODO: implement close');
  }
}

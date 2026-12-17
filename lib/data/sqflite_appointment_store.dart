import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../contract/services.dart';
import '../models/appointment.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  SqfliteAppointmentStore({DatabaseFactory? factory, String? path})
      : _factory = factory ?? databaseFactory,
        _path = path;

  static const _table = 'appointments';

  static const _orderBy = 'date DESC, time DESC';

  final DatabaseFactory _factory;
  final String? _path;
  Future<Database>? _db;

  // Opens the database on first use, then reuses it.
  Future<Database> get _database => _db ??= _open();

  Future<Database> _open() async {
    final path =
        _path ?? p.join(await _factory.getDatabasesPath(), 'medibook.db');
    return _factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) => db.execute('''
          CREATE TABLE $_table (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            doctorId INTEGER NOT NULL,
            doctorName TEXT NOT NULL,
            patientName TEXT NOT NULL,
            phone TEXT NOT NULL,
            date TEXT NOT NULL,
            time TEXT NOT NULL,
            userEmail TEXT NOT NULL
          )
        '''),
      ),
    );
  }

  @override
  Future<int> insert(Appointment appointment) async {
    final db = await _database;
    // The contract says the id is ignored, so SQLite assigns one.
    final values = appointment.toMap()..remove('id');
    return db.insert(_table, values);
  }

  @override
  Future<List<Appointment>> getAll() async {
    final db = await _database;
    final rows = await db.query(_table, orderBy: _orderBy);
    return rows.map(Appointment.fromMap).toList();
  }

  @override
  Future<void> delete(int id) async {
    final db = await _database;
    await db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<void> close() async {
    final opening = _db;
    _db = null;
    if (opening != null) await (await opening).close();
  }
}
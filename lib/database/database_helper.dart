import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/appointment.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();

  static final DatabaseHelper instance =
  DatabaseHelper._privateConstructor();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'maw3edy.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE appointments (
            id TEXT PRIMARY KEY,
            doctorName TEXT NOT NULL,
            specialty TEXT NOT NULL,
            date TEXT NOT NULL,
            time TEXT NOT NULL,
            status TEXT NOT NULL
          )
        ''');
      },
    );
  }

  Future<void> insertAppointment(
      Appointment appointment,
      ) async {
    final database = await instance.database;

    await database.insert(
      'appointments',
      {
        'id': appointment.id,
        'doctorName': appointment.doctorName,
        'specialty': appointment.specialty,
        'date': appointment.date,
        'time': appointment.time,
        'status': appointment.status,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Appointment>> getAppointments() async {
    final database = await instance.database;

    final result = await database.query(
      'appointments',
      orderBy: 'date ASC',
    );

    return result.map((item) {
      return Appointment(
        id: item['id'] as String,
        doctorName: item['doctorName'] as String,
        specialty: item['specialty'] as String,
        date: item['date'] as String,
        time: item['time'] as String,
        status: item['status'] as String,
      );
    }).toList();
  }

  Future<void> deleteAppointment(String id) async {
    final database = await instance.database;

    await database.delete(
      'appointments',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
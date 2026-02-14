import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBService {
  static final DBService instance = DBService._internal();

  DBService._internal();

  late Database database;

  Future<void> init() async {
    database = await openDatabase(
      join(await getDatabasesPath(), 'city.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          create table city(
            id int primary key,
            latitude real not null,
            longitude real not null,
            name text not null,
            country text not null,
            timestamp int not null
          )''');
      },
    );
  }
}

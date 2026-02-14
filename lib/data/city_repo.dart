import 'package:my_app/models/city.dart';
import 'package:my_app/services/db_service.dart';

class CityRepo {
  final db = DBService.instance.database;

  Future<List<City>> getCities() async {
    final result = await db.query('city', orderBy: 'timestamp desc');
    return result.map<City>((e) => City.fromJson(e)).toList();
  }

  Future<void> insertCity(City city) async {
    db.insert('city', city.toMap(), conflictAlgorithm: .ignore);
  }

  Future<void> deleteCity(int id) async {
    db.delete('city', where: 'id = ?', whereArgs: [id]);
  }
}

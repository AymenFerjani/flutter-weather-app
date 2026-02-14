import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:my_app/data/city_repo.dart';
import 'package:my_app/models/city.dart';
import 'package:my_app/models/weather_city.dart';

class WeatherService {
  Future<City> fetchCity(String name) async {
    final url = Uri.parse(
      "https://geocoding-api.open-meteo.com/v1/search?name=$name&count=1&language=fr",
    );

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data["results"] != null && data["results"].isNotEmpty) {
        return City.fromJson(data["results"][0]);
      } else {
        throw ("Impossible de trouver la ville $name");
      }
    } else {
      throw ("Erreur pendant la recherche de la ville");
    }
  }

  Future<List<WeatherCity>> fetchWeather() async {
    final cities = await CityRepo().getCities();
    final latitudes = cities.map((city) => city.latitude).toList().join(',');
    final longitudes = cities.map((city) => city.longitude).toList().join(',');
    if (latitudes.isEmpty || longitudes.isEmpty) {
      return [];
    }
    final url = Uri.parse(
      "https://api.open-meteo.com/v1/forecast?latitude=$latitudes&longitude=$longitudes&current=temperature_2m,is_day,weather_code,wind_speed_10m",
    );
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List<WeatherCity> weather;
      if (data.isNotEmpty) {
        if (data is List) {
          weather = data
              .map<WeatherCity>((e) => WeatherCity.fromJson(e))
              .toList();
        } else {
          weather = [WeatherCity.fromJson(data)];
        }
        for (int i = 0; i < weather.length; i++) {
          weather[i].name = cities[i].name;
          weather[i].country = cities[i].country;
        }
        return weather;
      } else {
        return [];
      }
    } else {
      throw ("Erreur pendant la récupération des données");
    }
  }
}

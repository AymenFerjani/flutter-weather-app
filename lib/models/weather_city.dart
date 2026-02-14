class WeatherCity {
  final double latitude;
  final double longitude;
  final double temp;
  final double windSpeed;
  final int weatherCode;
  final bool isDay;
  String? name;
  String? country;

  WeatherCity({
    required this.latitude,
    required this.longitude,
    required this.temp,
    required this.windSpeed,
    required this.weatherCode,
    required this.isDay,
    this.name,
    this.country,
  });

  factory WeatherCity.fromJson(Map<String, dynamic> json) {
    return WeatherCity(
      latitude: json["latitude"],
      longitude: json["longitude"],
      temp: json["current"]["temperature_2m"],
      windSpeed: json["current"]["wind_speed_10m"],
      weatherCode: json["current"]["weather_code"],
      isDay: json["current"]["is_day"] == 1,
    );
  }

  String getWeatherIconLink() {
    String link = '';
    switch (weatherCode) {
      case 0:
        link = 'assets/${isDay ? 'day_clear' : 'night_half_moon_clear'}.png';
        break;
      case 1 || 2:
        link =
            'assets/${isDay ? 'day_partial_cloud' : 'night_half_moon_partial_cloud'}.png';
        break;
      case 3:
        link = 'assets/overcast.png';
        break;
      case 45 || 48:
        link = 'assets/fog.png';
        break;
      case 51 ||
          53 ||
          55 ||
          56 ||
          57 ||
          61 ||
          63 ||
          65 ||
          66 ||
          67 ||
          80 ||
          81 ||
          82:
        link = 'assets/rain.png';
        break;
      case 71 || 73 || 75 || 77 || 85 || 86:
        link = 'assets/snow.png';
        break;
      case 95 || 96 || 99:
        link = 'assets/thunder.png';
    }
    return link;
  }

  @override
  String toString() {
    return "latitude: $latitude, longitude: $longitude, name: $name, country: $country";
  }
}

class City {
  final int id;
  final double latitude;
  final double longitude;
  final String name;
  final String country;

  City({
    required this.id,
    required this.latitude,
    required this.longitude,
    required this.name,
    required this.country,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    return City(
      id: json["id"],
      latitude: json["latitude"],
      longitude: json["longitude"],
      name: json["name"],
      country: json["country"],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "latitude": latitude,
      "longitude": longitude,
      "name": name,
      "country": country,
      "timestamp": DateTime.now().millisecondsSinceEpoch,
    };
  }

  @override
  String toString() {
    return "id: $id, latitude: $latitude, longitude: $longitude, name: $name, country: $country";
  }
}

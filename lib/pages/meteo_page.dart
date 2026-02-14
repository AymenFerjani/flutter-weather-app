import 'package:flutter/material.dart';
import 'package:my_app/models/weather_city.dart';
import 'package:my_app/services/weather_service.dart';
import 'package:my_app/widgets/app_bar.dart';
import 'package:my_app/widgets/bottom_nav_bar.dart';

class MeteoPage extends StatelessWidget {
  const MeteoPage({super.key});

  Future<List<WeatherCity>> getWeather() async {
    final weather = await WeatherService().fetchWeather();
    await Future.delayed(Duration(seconds: 1));
    return weather;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(titleText: 'Météo'),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: FutureBuilder(
          future: getWeather(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == .waiting) {
              return Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Text(
                  "Ajouter d'abord des villes pour voir la météo",
                  style: TextStyle(fontSize: 16),
                ),
              );
            } else {
              final data = snapshot.data!;
              return ListView.builder(
                itemCount: data.length,
                padding: EdgeInsets.all(10),
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsetsGeometry.all(10),
                    elevation: 10,
                    child: ListTile(
                      leading: Image.asset(
                        data[index].getWeatherIconLink(),
                        width: 50,
                        height: 50,
                      ),
                      title: Text(
                        "${data[index].name}, ${data[index].country}",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Image.asset('assets/temp.png', width: 32, height: 32),
                          Text(
                            "${data[index].temp} °C  ",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Image.asset('assets/wind.png', width: 32, height: 32),
                          Text(
                            " ${data[index].windSpeed} km/h",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
      bottomNavigationBar: MyBottomNavBar(context: context, index: 0),
    );
  }
}

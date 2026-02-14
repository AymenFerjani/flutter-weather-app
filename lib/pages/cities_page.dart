import 'package:flutter/material.dart';
import 'package:my_app/data/city_repo.dart';
import 'package:my_app/models/city.dart';
import 'package:my_app/widgets/app_bar.dart';
import 'package:my_app/widgets/bottom_nav_bar.dart';
import '../services/weather_service.dart';

class CitiesPage extends StatefulWidget {
  const CitiesPage({super.key});

  @override
  State<CitiesPage> createState() => _CitiesPageState();
}

class _CitiesPageState extends State<CitiesPage> {
  final _textFieldController = TextEditingController();
  final CityRepo _cityRepo = CityRepo();
  late Future<List<City>> _cities;

  @override
  void initState() {
    super.initState();
    _cities = loadCities();
  }

  Future<List<City>> loadCities() async {
    List<City> cities = await _cityRepo.getCities();
    await Future.delayed(Duration(seconds: 1));
    return cities;
  }

  void refresh() {
    _textFieldController.clear();
    setState(() {
      _cities = loadCities();
    });
  }

  Future<void> insertCity(String name) async {
    try {
      City city = await WeatherService().fetchCity(name);
      await _cityRepo.insertCity(city);
      refresh();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(e.toString())));
      }
    }
  }

  Future<void> deleteCity(int id) async {
    await _cityRepo.deleteCity(id);
    refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(titleText: 'Mes Villes'),
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        label: Text('Ajouter une ville'),
                      ),
                      controller: _textFieldController,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      //Récupérer le texte entrée par l'utilisateur
                      String name = _textFieldController.text.trim();
                      if (name.length < 2) {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text('Erreur'),
                            content: Text(
                              'Le nom de la ville doit avoir au moins 2 caractères',
                            ),
                            actions: [
                              FilledButton(
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                                child: Text('OK'),
                              ),
                            ],
                          ),
                        );
                        return;
                      }
                      insertCity(name);
                    },
                    icon: Icon(Icons.add),
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.lightBlueAccent,
                      ),
                    ),
                  ),
                ],
              ),
              Expanded(
                child: FutureBuilder(
                  future: _cities,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == .waiting) {
                      return Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(child: Text(snapshot.error.toString()));
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                        child: Text(
                          "Aucune ville ajoutée",
                          style: TextStyle(fontSize: 16),
                        ),
                      );
                    } else {
                      final data = snapshot.data!;
                      return ListView.builder(
                        itemCount: data.length,
                        itemBuilder: (context, index) {
                          return ListTile(
                            title: Text(
                              "${data[index].name}, ${data[index].country}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            subtitle: Text(
                              "Lat: ${data[index].latitude} Lon: ${data[index].longitude}",
                            ),
                            trailing: IconButton(
                              icon: Icon(Icons.delete),
                              color: Colors.red,
                              onPressed: () {
                                deleteCity(data[index].id);
                              },
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: MyBottomNavBar(context: context, index: 1),
    );
  }
}

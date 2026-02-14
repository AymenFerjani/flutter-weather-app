import 'package:flutter/material.dart';
import 'package:my_app/pages/cities_page.dart';
import 'package:my_app/services/db_service.dart';
import './pages/meteo_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DBService.instance.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/': (context) => MeteoPage(),
        '/cities': (context) => CitiesPage(),
      },
      initialRoute: '/',
    );
  }
}

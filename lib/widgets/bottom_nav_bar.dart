import 'package:flutter/material.dart';

class MyBottomNavBar extends Container {
  MyBottomNavBar({super.key, required BuildContext context, required int index})
    : super(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(width: 2, color: Colors.black12)),
        ),
        child: BottomNavigationBar(
          currentIndex: index,
          iconSize: 30,
          selectedItemColor: Colors.blue,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.sunny), label: 'Météo'),
            BottomNavigationBarItem(
              icon: Icon(Icons.location_city),
              label: 'Mes Villes',
            ),
          ],
          onTap: (value) {
            switch (value) {
              case 0:
                Navigator.of(context).pushNamed('/');
                break;
              case 1:
                Navigator.of(context).pushNamed('/cities');
                break;
            }
          },
        ),
      );
}

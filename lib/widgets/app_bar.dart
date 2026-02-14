import 'package:flutter/material.dart';

class MyAppBar extends AppBar {
  MyAppBar({super.key, required String titleText})
    : super(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.blue,
        title: Padding(
          padding: EdgeInsets.only(left: 50),
          child: Text(
            titleText,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      );
}

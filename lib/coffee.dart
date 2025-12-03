import 'package:flutter/material.dart';
import 'package:flutter_test_22/prefs.dart';
import 'package:flutter_test_22/styled_body_text.dart';

class Coffee extends StatelessWidget {
  const Coffee({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Get your coffee folks ",
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 25),
        ),
        backgroundColor: Colors.brown,
        centerTitle: true,
      ),
      body: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Container(
          color: Colors.brown[300],
          padding: const EdgeInsets.all(20),
          child: const StyledBodyText("choose your prefrences"),
        ),
        Container(
          color: Colors.brown[200],
          padding: const EdgeInsets.all(20),
          child: const Prefs(),
        ),
        Expanded(
            child: Image.asset(
          "assets/img/wallpaper.jpg",
          fit: BoxFit.fitWidth,
          alignment: Alignment.bottomCenter,
        ))
      ]),
    );
  }
}

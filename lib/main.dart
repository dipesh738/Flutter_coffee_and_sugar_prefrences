import 'package:flutter/material.dart';
import 'package:flutter_test_22/coffee.dart';
// import 'package:flutter_test_22/coffee.dart';

void main() {
  runApp(const MaterialApp(home: Coffee()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Candy Shop"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: Colors.brown,
            child: const Text("this is the home main page"),
          ),
          Expanded(child: Image.asset("assets/img/download.jpeg")),
          Expanded(child: Image.asset("assets/img/candy.jpeg")),

        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_test_22/styled_body_text.dart';
import 'package:flutter_test_22/styled_button.dart';

class Prefs extends StatefulWidget {
  const Prefs({super.key});

  @override
  State<Prefs> createState() => _PrefsState();
}

class _PrefsState extends State<Prefs> {
  int strength = 1;
  int sugar = 1;
  void increasesugar() {
    setState(() {
      sugar = sugar < 5 ? sugar + 1 : 0;
    });
  }

  void increaseBeans() {
    setState(() {
      strength = strength < 5 ? strength + 1 : 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const StyledBodyText("Strength: "),
            for (int i = 0; i < strength; i++)
              Image.asset(
                "assets/img/bean.jpeg",
                width: 25,
                color: Colors.brown[200],
                colorBlendMode: BlendMode.multiply,
              ),
            const Expanded(child: SizedBox()),
            StyledButton(
              onPressed: increaseBeans,
              child: const Text("+"),
            )
          ],
        ),
        Row(
          children: [
            const StyledBodyText("Sugars: "),
            if (sugar == 0)
              const Text(
                "No sugar",
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            for (int i = 0; i < sugar; i++)
              Image.asset(
                "assets/img/cube.jpeg",
                width: 25,
                color: Colors.brown[200],
                colorBlendMode: BlendMode.multiply,
              ),
            const Expanded(child: SizedBox()),
            StyledButton(onPressed: increasesugar, child: const Text("+"))
          ],
        )
      ],
    );
  }
}

import 'package:flutter/material.dart';

class CoffeePrefs extends StatefulWidget {
  const CoffeePrefs({super.key});

  @override
  State<CoffeePrefs> createState() => _CoffeePrefsState();
}

class _CoffeePrefsState extends State<CoffeePrefs> {
  int strength = 1;
  int sugar = 1;

  void increaseStrength() {
    setState(() {
      strength = strength < 5 ? strength + 1 : 1;
    });
  }

  void increaseSugar() {
    setState(() {
      sugar = sugar < 5 ? sugar + 1 : 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text("Strength: ", style: TextStyle(color: Colors.white)),

            for (int i = 0; i < strength; i++)
              Image.asset("assets/coffee_bean.png", width: 20),

            Expanded(child: SizedBox()),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 142, 25, 163),
              ),
              onPressed: increaseStrength,
              child: Text("+"),
            ),
          ],
        ),
        Row(
          children: [
            Text("Sugars: ", style: TextStyle(color: Colors.white)),

            if(sugar == 0)
              Text("No sugar...", style: TextStyle(color: Colors.white)),

            for (int i = 0; i < sugar; i++)
              Image.asset("assets/sugar_cube.png", width: 20),

            Expanded(child: SizedBox()),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 142, 25, 163),
                foregroundColor: Colors.white,
              ),
              onPressed: increaseSugar,
              child: Text("+"),
            ),
          ],
        ),
      ],
    );
  }
}

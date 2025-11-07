import 'package:coffee_card/coffee_prefs.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home", style: TextStyle(color: Colors.white),),
        backgroundColor: const Color.fromARGB(255, 142, 25, 163),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: const Color.fromARGB(255, 205, 67, 230),
            width: 100,
            padding: EdgeInsets.all(20),
            child: Text("Kazy Coffee", style: TextStyle(color: Colors.white),),
          ),
          Container(
            color: const Color.fromARGB(255, 214, 115, 231),
            width: 100,
            padding: EdgeInsets.all(20),
            child: CoffeePrefs()
          ),
          Expanded(
            child: Image.asset("assets/coffee_bg2.jpg",
            fit: BoxFit.fill,
            alignment: Alignment.bottomCenter,))
        ]
      )
    );
  }
}
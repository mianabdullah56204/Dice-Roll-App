import 'dart:math';
import 'package:flutter/material.dart';

class DiceRollApp extends StatefulWidget {
  const DiceRollApp({super.key});

  @override
  State<DiceRollApp> createState() => _DiceRollAppState();
}

class _DiceRollAppState extends State<DiceRollApp> {
  int diceNumber = 1;

  void rollDice() {
    setState(() {
      diceNumber = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF80CBC4),
      appBar: AppBar(title: Text("Dice Roll App"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/dice$diceNumber.png", width: 150, height: 150),
            SizedBox(height: 80),
            ElevatedButton(
              onPressed: rollDice,
              child: Text("Roll Dice", style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ),
    );
  }
}

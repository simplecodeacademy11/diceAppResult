import 'dart:math';
import 'package:di_app/result_page.dart';
import 'package:flutter/material.dart';

class DiceHome extends StatefulWidget {
  const DiceHome({super.key});

  @override
  State<DiceHome> createState() => _DiceHomeState();
}

class _DiceHomeState extends State<DiceHome> {
  int leftDice = 1;
  int rightDice = 1;
  int resultScore = 0;

  void rollDice() {
    setState(() {
      leftDice = Random().nextInt(6) + 1;
      rightDice = Random().nextInt(6) + 1;
      resultScore = leftDice + rightDice;
    });
  }

  void gotoResult() {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (_) => ResultPage(
                  score: resultScore,
                )));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text('Dice App'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              resultScore.toString(),
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(
              height: 56,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'images/dice$leftDice.png',
                  width: 100,
                ),
                const SizedBox(
                  width: 16,
                ),
                Image.asset(
                  'images/dice$rightDice.png',
                  width: 100,
                )
              ],
            ),
            const SizedBox(
              height: 16,
            ),
            ElevatedButton(onPressed: rollDice, child: Text('Roll Dice')),
            const SizedBox(
              height: 16,
            ),
            TextButton(onPressed: gotoResult, child: Text('Result Page'))
          ],
        ),
      ),
    );
  }
}

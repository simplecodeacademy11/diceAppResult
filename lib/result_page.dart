import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final int? score;
  const ResultPage({super.key, this.score});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Result Score'),
      ),
      body: Center(
        child: Column(
          children: [
            const Icon(
              Icons.emoji_events,
              size: 80,
            ),
            const SizedBox(
              height: 16,
            ),
            Text(
              'tani onoo $score',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Dahin togloh'))
          ],
        ),
      ),
    );
  }
}

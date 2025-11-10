import 'package:flutter/material.dart';

class Feelings extends StatefulWidget {
  const Feelings({super.key});

  State<Feelings> createState() {
    return _FeelingsState();
  }
}

class _FeelingsState extends State<Feelings> {
  String UserChoice = '';
  int HappyCount = 0;
  int TiredCount = 0;
  int AngryCount = 0;

  final List<String> Choices = ['😊','😡','😴'];




  void PressOnHappy() {
    UserChoice = '😊';
    HappyCount++;
  }

  void PressOnTired() {
    UserChoice = '😴';
    TiredCount++;
  }

  void PressOnAngry() {
    UserChoice ='😡';
    AngryCount++;
  }

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'How Do You Feel Today?',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            ),
            SizedBox(height: 20),
 Text('${Choices}'),
            ElevatedButton(
              onPressed: PressOnHappy,
              child: Text('😊Happy', style: TextStyle(fontSize: 20)),
            ),
            SizedBox(width: 20),
            ElevatedButton(
              onPressed: PressOnTired,
              child: Text('😴Tired', style: TextStyle(fontSize: 20)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: PressOnAngry,
              child: Text('😡Angry', style: TextStyle(fontSize: 20)),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  UserChoice = '';
                  HappyCount = 0;
                  AngryCount = 0;
                  TiredCount = 0;
                });
              },
              child: Text(
                'Reset',
                style: TextStyle(fontSize: 20, color: Colors.green),
              ),
            ),
            SizedBox(height: 20),
            Text('😊Happy:${HappyCount}', style: TextStyle(fontSize: 20)),

            Text('😴Tired:${TiredCount}', style: TextStyle(fontSize: 20)),

            Text('😡Angry:${AngryCount}', style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}

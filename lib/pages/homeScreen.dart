import 'package:flutter/material.dart';
import 'package:sustainability_app/pages/quizScreen.dart';
import 'package:sustainability_app/pages/videoScreen.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: Text(
          "SUSTAINABILITY APP",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome This is the Home Screen"),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Quizscreen()),
                );
              },
              child: Text("Start Quiz"),
            ),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Videoscreen()),
                );
              },
              child: Text("Start Video"),
            ),
          ],
        ),
      ),
    );
  }
}

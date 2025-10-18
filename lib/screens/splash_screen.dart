import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:note_app/screens/notes_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => NotesScreen()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/animation/notes_splash.json',
              fit: BoxFit.cover,
            ),
            // SizedBox(height: 5),
            Text(
              'My Notes',
              style: TextStyle(
                fontSize: 40,
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
              ),
            ),
            // Icon(Icons.note, size: 100, color: Colors.white),
            // SizedBox(height: 20),
            // Text(
            //   'Notes App',
            //   style: TextStyle(fontSize: 30, color: Colors.white),
            // ),
          ],
        ),
      ),
    );
  }
}

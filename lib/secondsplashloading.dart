import 'dart:async';

import 'package:flutter/material.dart';
import 'package:islam/qiblamappping.dart';

class SplashLoading extends StatefulWidget {
  const SplashLoading({super.key});

  @override
  State<SplashLoading> createState() => _SplashLoadingState();
}

class _SplashLoadingState extends State<SplashLoading> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => QiblaMappingSplash()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orangeAccent, Colors.pinkAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          // Center widget to center all child elements
          child: Column(
            mainAxisSize: MainAxisSize.min, // To take only the necessary space
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Text 'اسلام 360' in the center
              Text(
                "اسلام 360",
                style: TextStyle(
                  fontSize: 36,
                  color: Colors.white,
                  fontFamily: 'YourArabicFont',
                ),
              ),
              SizedBox(height: 20),
              // Circular progress indicator in the center
              CircularProgressIndicator(color: Colors.white),
              SizedBox(height: 20),
              // 'Please Wait...' message in the center
              Text(
                "Setting up Islam360 on your phone\nPlease Wait...",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

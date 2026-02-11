import 'dart:math';

import 'package:flutter/material.dart';

import 'package:rxdart/rxdart.dart';

class SpinWheel extends StatefulWidget {
  const SpinWheel({super.key});

  @override
  State<SpinWheel> createState() => _SpinWheelState();
}

class _SpinWheelState extends State<SpinWheel> {
  final selected = BehaviorSubject<int>();

  List<String> itemImages = [
    'assets/tasbih.png',
    'assets/torch.png',
    'assets/quran.png',
    'assets/rupee.png',
    'assets/cap.png',
    'assets/duaaa.png',
  ];

  List<Color> segmentColors = [
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple,
    Colors.yellow,
  ];

  List<int> topRowValues = [100, 200, 300, 400, 500, 600];

  String reward = '';

  @override
  void dispose() {
    selected.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Your Spin Wheel Widget Here
        ],
      ),
    );
  }
}

class DottedBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.orange
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Increase the radius to draw the border outside the wheel
    final double radius = size.width / 2 + 8; // Adjust the 8 value as needed
    const int dotsCount = 50;
    const double dotSize = 3;

    for (int i = 0; i < dotsCount; i++) {
      final double angle = (5 * pi * i) / dotsCount;
      final double dx = radius + radius * 0.9 * cos(angle);
      final double dy = radius + radius * 0.9 * sin(angle);

      canvas.drawCircle(Offset(dx, dy), dotSize, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

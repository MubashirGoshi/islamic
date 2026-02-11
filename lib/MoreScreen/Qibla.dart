import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_qiblah/flutter_qiblah.dart';
import 'package:permission_handler/permission_handler.dart';

class QiblahScreen extends StatefulWidget {
  const QiblahScreen({super.key});

  @override
  State<QiblahScreen> createState() => _QiblahScreenState();
}

Animation<double>? animation;
AnimationController? _animationController;
double begin = 0.0;

class _QiblahScreenState extends State<QiblahScreen>
    with SingleTickerProviderStateMixin {
  bool _hasPermission = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    animation = Tween(begin: 0.0, end: 0.0).animate(_animationController!);
    _checkPermission();
  }

  Future<void> _checkPermission() async {
    final status = await Permission.locationWhenInUse.status;

    if (status.isGranted) {
      setState(() {
        _hasPermission = true;
      });
    } else if (status.isDenied || status.isPermanentlyDenied) {
      await Permission.locationWhenInUse.request();
      _checkPermission(); // Re-check after requesting permissions
    }
  }

  @override
  void dispose() {
    _animationController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                'assets/back.jpg', // Background image
              ), // Set your background image
              fit: BoxFit.cover, // Cover the entire screen
            ),
          ),
          child: _hasPermission
              ? StreamBuilder<QiblahDirection>(
                  stream: FlutterQiblah.qiblahStream,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: Colors.grey,
                        ),
                      );
                    }

                    final qiblahDirection = snapshot.data;
                    if (qiblahDirection == null) {
                      return const Center(
                        child: Text("Unable to determine Qibla direction."),
                      );
                    }

                    animation = Tween(
                      begin: begin,
                      end: (qiblahDirection.qiblah * (pi / 180) * -1),
                    ).animate(_animationController!);
                    begin = (qiblahDirection.qiblah * (pi / 180) * -1);
                    _animationController!.forward(from: 0);

                    return Center(
                      child: SizedBox(
                        child: AnimatedBuilder(
                          animation: animation!,
                          builder: (context, child) => Transform.rotate(
                            angle: animation!.value,
                            child: Image.asset(
                              'assets/qibimage.png',
                              height: MediaQuery.of(context).size.height *
                                  0.8, // 80% of screen height
                              width: MediaQuery.of(context).size.width *
                                  0.8, // 80% of screen width
                              fit: BoxFit.contain, // Adjust the fit mode
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                )
              : Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Location permission is required to determine Qibla direction.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _checkPermission,
                        child: const Text("Grant Permission"),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:islam/Dashborad.dart';
import 'package:permission_handler/permission_handler.dart';

class QiblaMappingSplash extends StatefulWidget {
  const QiblaMappingSplash({super.key});

  @override
  State<QiblaMappingSplash> createState() => _QiblaMappingSplashState();
}

class _QiblaMappingSplashState extends State<QiblaMappingSplash> {
  // Function to navigate to the dashboard
  void _navigateToDashboard() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Dashborad()),
    );
  }

  // Function to request location permission
  Future<void> _requestLocationPermission() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      // Navigate to dashboard after permission is granted
      _navigateToDashboard();
    } else if (status.isDenied || status.isPermanentlyDenied) {
      // Handle denied permission (optional)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Location permission is required to proceed.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFE3C4FF), // Light gradient color
                  Color(0xFFFAE4F0), // Bottom gradient color
                ],
              ),
            ),
          ),
          // Content
          Column(
            children: [
              // Qibla Text and Skip Button in One Row
              Padding(
                padding: const EdgeInsets.only(top: 40, left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 140),
                        child: const Text(
                          'Qibla',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _navigateToDashboard,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 60), // Add spacing below the row
              Expanded(
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Compass
                      Image.asset(
                        'assets/commpas.png', // Add a compass image to your assets
                        height: 250,
                        width: 250,
                      ),
                      // Qibla Icon
                      Positioned(
                        top: 10,
                        right: 35,
                        child: Image.asset(
                          'assets/kaaba.png', // Add Qibla Kaaba image to assets
                          height: 35,
                          width: 35,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50), // Spacing below compass
              // Instruction Text
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  'The app needs your location to calculate accurate prayer times & qibla location',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Allow Button
              ElevatedButton(
                onPressed: _requestLocationPermission,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 100, vertical: 12), // Adjust width and height
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: const Text(
                  'ALLOW',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Camel Silhouette and Bottom Gradient
              Expanded(
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 20, left: 100),
                        child: Image.asset(
                          'assets/cammmel.png', // Add camel silhouette image to assets
                          height: 100,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    // Bottom Gradient Area
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 50,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color.fromARGB(0, 17, 128, 231),
                              Color.fromARGB(248, 179, 184, 245),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

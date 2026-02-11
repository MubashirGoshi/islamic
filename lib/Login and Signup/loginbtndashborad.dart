import 'package:flutter/material.dart';
import 'package:islam/Login%20and%20Signup/Login.dart';

class LoginDashboard extends StatefulWidget {
  const LoginDashboard({super.key});

  @override
  State<LoginDashboard> createState() => _LoginDashboardState();
}

class _LoginDashboardState extends State<LoginDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFE8EAF6), // Light purple at the top
                  Color(0xFFFFF3E0), // Light pink at the bottom
                ],
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const SizedBox(height: 30),
                // Skip button
                Align(
                  alignment: Alignment.topRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Title and Features
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Login and Avail",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        _BulletPoint(
                          text: "Syncing of data across devices",
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        _BulletPoint(
                          text:
                              "Never lose your data (Bookmarks + Notes) even if changing your device",
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        _BulletPoint(
                          text:
                              "Contact Islam360 through WhatsApp for support & marketing",
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        _BulletPoint(
                          text: "Seamless experience through the app.",
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                Column(
                  children: [
                    _SocialLoginButton(
                      text: "Login with Gmail",
                      color: Colors.white,
                      imagePath:
                          'assets/email.png', // Replace with your Gmail logo asset
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => LoginScreen()));
                      },
                    ),
                    const SizedBox(height: 20),
                    _SocialLoginButton(
                      text: "Login with Facebook",
                      color: Colors.white,
                      imagePath:
                          'assets/face.png', // Replace with your Facebook logo asset
                      onPressed: () {},
                    ),
                    const SizedBox(height: 20),
                    _SocialLoginButton(
                      text: "Login with Google",
                      color: Colors.white,
                      imagePath:
                          'assets/goog.png', // Replace with your Google logo asset
                      onPressed: () {},
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () {
                        // Handle privacy policy link
                      },
                      child: const Text(
                        "By login you agree to Privacy Policy\n and Terms Of Use",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Bottom Image
                Expanded(
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 20, left: 100),
                          child: Image.asset(
                            'assets/eid.png', // Add camel silhouette image to assets
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      // Bottom Gradient Area
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          height: 50,
                          width: MediaQuery.of(context)
                              .size
                              .width, // Full width of the screen
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color.fromARGB(0, 91, 159, 223),
                                Color.fromARGB(248, 84, 91, 167),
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
          ),
        ],
      ),
    );
  }
}

class _BulletPoint extends StatelessWidget {
  final String text;

  const _BulletPoint({required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.check_circle,
          color: Colors.black87,
          size: 18,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 16, color: Colors.black),
          ),
        ),
      ],
    );
  }
}

class _SocialLoginButton extends StatelessWidget {
  final String text;
  final Color color;
  final String imagePath; // Path to the image asset
  final VoidCallback onPressed;

  const _SocialLoginButton({
    required this.text,
    required this.color,
    required this.imagePath,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity, // Ensures all buttons are the same width
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 10,
          backgroundColor: color,
          foregroundColor: Colors.black, // Set the text color
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25), // Added corner radius
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              height: 24, // Set the desired height for the image
              width: 24, // Set the desired width for the image
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 10), // Space between image and text
            Text(
              text,
              style: const TextStyle(
                color: Colors.black, // Explicitly set text color to black
                fontWeight: FontWeight.bold, // Optional: make text bold
              ),
            ),
          ],
        ),
      ),
    );
  }
}

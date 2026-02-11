import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class SocialLive extends StatefulWidget {
  const SocialLive({super.key});

  @override
  State<SocialLive> createState() => _SocialLiveState();
}

class _SocialLiveState extends State<SocialLive> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedTextKit(
          animatedTexts: [
            TyperAnimatedText(
              "Coming Soon...",
              textStyle: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              speed: const Duration(milliseconds: 100),
            ),
          ],
          repeatForever: true, // Keeps animating indefinitely
        ),
      ),
    );
  }
}

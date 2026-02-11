import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Salahtracker extends StatefulWidget {
  const Salahtracker({super.key});

  @override
  State<Salahtracker> createState() => _SalahtrackerState();
}

class _SalahtrackerState extends State<Salahtracker> {
  // Function to open the YouTube URL
  Future<void> _launchYouTubeTutorial() async {
    const url = 'https://youtu.be/8e7G75r51QA?si=IDNNRKbBT2qgsebD';
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the tutorial.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Salah Tracker Tutorial"),
      content: const Text(
          "Do you want to watch a video tutorial for Salah Tracker?"),
      actions: [
        TextButton(
          onPressed: () {
            _launchYouTubeTutorial(); // Launch the YouTube video
          },
          child: const Text("YES"),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context); // Close dialog
          },
          child: const Text("NO"),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context); // Close dialog
          },
          child: const Text("DON'T REMIND ME AGAIN"),
        ),
      ],
    );
  }
}

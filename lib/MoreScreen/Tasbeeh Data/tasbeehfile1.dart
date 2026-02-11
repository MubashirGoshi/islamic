import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TasbeehScreen extends StatefulWidget {
  final String arabicText;
  final String uniqueKey;

  const TasbeehScreen(
      {super.key, required this.arabicText, required this.uniqueKey});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {
  int counter = 0;
  bool isMicOn = false;
  final AudioPlayer _audioPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _loadCounter();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _loadCounter() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      counter = prefs.getInt(widget.uniqueKey) ?? 0;
    });
  }

  Future<void> _saveCounter() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(widget.uniqueKey, counter);
  }

  void incrementCounter() {
    setState(() {
      counter++;
      _saveCounter();
      if (isMicOn) {
        _playClickSound();
      }
    });
  }

  void resetCounter() {
    setState(() {
      counter = 0;
      _saveCounter();
    });
  }

  void toggleMic() {
    setState(() {
      isMicOn = !isMicOn;
    });
  }

  Future<void> _playClickSound() async {
    await _audioPlayer.play(AssetSource('click.mp3'));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double screenWidth = constraints.maxWidth;
        double cardPadding = screenWidth * 0.05;
        double iconSize = screenWidth * 0.08;
        double textSize = screenWidth * 0.06;

        return Scaffold(
          appBar: AppBar(
            title: const Text("Tasbeeh"),
            centerTitle: true,
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.brown, Colors.amber],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: screenWidth * 0.7,
                child: Stack(
                  children: [
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 5,
                      margin: EdgeInsets.symmetric(horizontal: cardPadding),
                      child: Container(
                        padding: EdgeInsets.all(cardPadding * 0.7),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Colors.green[100],
                        ),
                        child: Center(
                          child: Text(
                            widget.arabicText,
                            style: TextStyle(
                              fontSize: textSize,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                            textDirection: TextDirection.rtl,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 0,
                      left: cardPadding,
                      child: Image.asset('assets/tleft.png',
                          width: iconSize, height: iconSize),
                    ),
                    Positioned(
                      top: 0,
                      right: cardPadding,
                      child: Image.asset('assets/tright.png',
                          width: iconSize, height: iconSize),
                    ),
                    Positioned(
                      bottom: 0,
                      left: cardPadding,
                      child: Image.asset('assets/bleft.png',
                          width: iconSize, height: iconSize),
                    ),
                    Positioned(
                      bottom: 0,
                      right: cardPadding,
                      child: Image.asset('assets/bright.png',
                          width: iconSize, height: iconSize),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(
                      isMicOn ? Icons.mic : Icons.mic_off,
                      size: iconSize,
                    ),
                    onPressed: toggleMic,
                  ),
                  SizedBox(width: screenWidth * 0.1),
                  Text(
                    "Set Goals",
                    style: TextStyle(
                        fontSize: textSize * 0.6, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: screenWidth * 0.1),
                  IconButton(
                    icon: Icon(Icons.refresh, size: iconSize),
                    onPressed: resetCounter,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                "$counter",
                style: TextStyle(
                  fontSize: textSize * 1.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: incrementCounter,
            backgroundColor: Colors.green,
            child: Icon(Icons.add, size: iconSize * 0.8),
          ),
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
        );
      },
    );
  }
}

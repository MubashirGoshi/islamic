// Different screens for each dua
import 'dart:io';
import 'dart:ui';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class Ramzaan extends StatefulWidget {
  const Ramzaan({super.key});

  @override
  State<Ramzaan> createState() => _RamzaanState();
}

class _RamzaanState extends State<Ramzaan> {
  final List<Map<String, String>> duas = [
    {"number": "1", "text": " روزہ کھولنے کے وقت کی دعا  "},
    {"number": "2", "text": "کھانے سے پہلے دعا"},
    {"number": "3", "text": "کھانا کھانے سے فارغ ہونے کی دعائیں"},
    {"number": "4", "text": " سحری کی دعا"},
    {"number": "5", "text": "افطار کروانے والے کے لئے دعا"},
  ];

  void navigateToScreen(int number) {
    if (number == 1) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => const DuaScreen1()));
    } else if (number == 2) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => const DuaScreen2()));
    } else if (number == 3) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => const DuaScreen3()));
    } else if (number == 4) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => const DuaScreen4()));
    } else if (number == 5) {
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => const DuaScreen5()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Ramadan Dua",
          style: TextStyle(
            color: Color.fromARGB(255, 231, 238, 229),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/back.jpg', // Background image
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              const SizedBox(height: 100), // Space for AppBar
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFFEFF6F0), // Light greenish background
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(25)),
                  ),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    itemCount: duas.length,
                    itemBuilder: (context, index) {
                      return Card(
                        elevation: 0,
                        color: Colors.green,
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                        child: GestureDetector(
                          onTap: () {
                            int duaNumber =
                                int.tryParse(duas[index]["number"]!) ?? 0;
                            navigateToScreen(duaNumber);
                          },
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 15),
                            leading: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.green.shade200,
                              ),
                              child: Text(
                                duas[index]["number"]!,
                                style: const TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                            ),
                            title: Text(
                              duas[index]["text"]!,
                              textAlign: TextAlign.right,
                              style: const TextStyle(fontSize: 16),
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios,
                                color: Colors.black),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DuaScreen1 extends StatefulWidget {
  const DuaScreen1({super.key});

  @override
  State<DuaScreen1> createState() => _DuaScreen1State();
}

class _DuaScreen1State extends State<DuaScreen1> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  bool isLiked = false;
  final GlobalKey _globalKey = GlobalKey();

  void _playAudio() async {
    await _audioPlayer.play(UrlSource(
        "https://example.com/audio.mp3")); // Replace with actual audio URL
    setState(() {
      isPlaying = true;
    });
  }

  void _stopAudio() async {
    await _audioPlayer.stop();
    setState(() {
      isPlaying = false;
    });
  }

  Future<void> _shareCard() async {
    RenderRepaintBoundary boundary =
        _globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    var image = await boundary.toImage();
    var byteData = await image.toByteData(format: ImageByteFormat.png);
    var pngBytes = byteData!.buffer.asUint8List();

    // Save & Share
    final tempDir = await getTemporaryDirectory();
    final file =
        await File('${tempDir.path}/dua_card.png').writeAsBytes(pngBytes);
    Share.shareFiles([file.path], text: "Ramadan Mubarak - Dua for Iftar!");
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF6F0),
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Center(child: Text("Ramadan Mubarak")),
      ),
      body: Center(
        child: Stack(
          children: [
            RepaintBoundary(
              key: _globalKey,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  color: Colors.green,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Arabic Text
                        const Text(
                          "اَللّٰهُمَّ اِنِّی لَکَ صُمْتُ وَبِکَ اٰمَنْتُ وَعَلَيْکَ تَوَکَّلْتُ وَعَلٰی رِزْقِکَ اَفْطَرْتُ",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        // Translation
                        const Text(
                          "رزق سے میں نے روزہ کھولا بے شک میں نے تیرے لیے روزہ رکھا، تجھ پر ایمان لایا، تجھ پر ہی بھروسہ کیا اور تیرے ہی",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                        const SizedBox(height: 80),
                        // Play & Stop Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // IconButton(
                            //   icon: Icon(
                            //     isPlaying ? Icons.stop : Icons.play_arrow,
                            //     size: 40,
                            //     color: Colors.green,
                            //   ),
                            //   onPressed: isPlaying ? _stopAudio : _playAudio,
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Corner Images
            Positioned(
                top: 20,
                left: 20,
                child: Image.asset('assets/tleft.png', width: 40)),
            Positioned(
                top: 20,
                right: 20,
                child: Image.asset('assets/tright.png', width: 40)),
            Positioned(
                bottom: 20,
                left: 20,
                child: Image.asset('assets/bleft.png', width: 40)),
            Positioned(
                bottom: 20,
                right: 20,
                child: Image.asset('assets/bright.png', width: 40)),

            // Share Icon (Top Left)
            Positioned(
              bottom: 40,
              left: 20,
              child: IconButton(
                icon: const Icon(Icons.share, size: 40, color: Colors.white),
                onPressed: _shareCard,
              ),
            ),

            // Heart Icon (Bottom Right)
            Positioned(
              bottom: 40,
              right: 20,
              child: IconButton(
                icon: Icon(Icons.favorite,
                    size: 40, color: isLiked ? Colors.red : Colors.white),
                onPressed: () {
                  setState(() {
                    isLiked = !isLiked;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DuaScreen2 extends StatefulWidget {
  const DuaScreen2({super.key});

  @override
  State<DuaScreen2> createState() => _DuaScreen2State();
}

class _DuaScreen2State extends State<DuaScreen2> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  bool isLiked = false;
  final GlobalKey _globalKey = GlobalKey();

  void _playAudio() async {
    await _audioPlayer.play(UrlSource(
        "https://example.com/audio.mp3")); // Replace with actual audio URL
    setState(() {
      isPlaying = true;
    });
  }

  void _stopAudio() async {
    await _audioPlayer.stop();
    setState(() {
      isPlaying = false;
    });
  }

  Future<void> _shareCard() async {
    RenderRepaintBoundary boundary =
        _globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    var image = await boundary.toImage();
    var byteData = await image.toByteData(format: ImageByteFormat.png);
    var pngBytes = byteData!.buffer.asUint8List();

    // Save & Share
    final tempDir = await getTemporaryDirectory();
    final file =
        await File('${tempDir.path}/dua_card.png').writeAsBytes(pngBytes);
    Share.shareFiles([file.path], text: "Ramadan Mubarak - Dua for Iftar!");
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF6F0),
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Center(child: Text("Ramadan Mubarak")),
      ),
      body: Center(
        child: Stack(
          children: [
            RepaintBoundary(
              key: _globalKey,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  color: Colors.green,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Arabic Text
                        const Text(
                          "بِسْمِ اللَّهِ وَعَلَى بَرَكَةِ اللَّهِ",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        // Translation
                        const Text(
                          "اللہ کے نام سے اور اللہ کی برکت کے ساتھ",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                        const SizedBox(height: 80),
                        // Play & Stop Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // IconButton(
                            //   icon: Icon(
                            //     isPlaying ? Icons.stop : Icons.play_arrow,
                            //     size: 40,
                            //     color: Colors.green,
                            //   ),
                            //   onPressed: isPlaying ? _stopAudio : _playAudio,
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Corner Images
            Positioned(
                top: 20,
                left: 20,
                child: Image.asset('assets/tleft.png', width: 40)),
            Positioned(
                top: 20,
                right: 20,
                child: Image.asset('assets/tright.png', width: 40)),
            Positioned(
                bottom: 20,
                left: 20,
                child: Image.asset('assets/bleft.png', width: 40)),
            Positioned(
                bottom: 20,
                right: 20,
                child: Image.asset('assets/bright.png', width: 40)),

            // Share Icon (Top Left)
            Positioned(
              bottom: 40,
              left: 20,
              child: IconButton(
                icon: const Icon(Icons.share, size: 40, color: Colors.white),
                onPressed: _shareCard,
              ),
            ),

            // Heart Icon (Bottom Right)
            Positioned(
              bottom: 40,
              right: 20,
              child: IconButton(
                icon: Icon(Icons.favorite,
                    size: 40, color: isLiked ? Colors.red : Colors.white),
                onPressed: () {
                  setState(() {
                    isLiked = !isLiked;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DuaScreen3 extends StatefulWidget {
  const DuaScreen3({super.key});

  @override
  State<DuaScreen3> createState() => _DuaScreen3State();
}

class _DuaScreen3State extends State<DuaScreen3> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  bool isLiked = false;
  final GlobalKey _globalKey = GlobalKey();

  void _playAudio() async {
    await _audioPlayer.play(UrlSource(
        "https://example.com/audio.mp3")); // Replace with actual audio URL
    setState(() {
      isPlaying = true;
    });
  }

  void _stopAudio() async {
    await _audioPlayer.stop();
    setState(() {
      isPlaying = false;
    });
  }

  Future<void> _shareCard() async {
    RenderRepaintBoundary boundary =
        _globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    var image = await boundary.toImage();
    var byteData = await image.toByteData(format: ImageByteFormat.png);
    var pngBytes = byteData!.buffer.asUint8List();

    // Save & Share
    final tempDir = await getTemporaryDirectory();
    final file =
        await File('${tempDir.path}/dua_card.png').writeAsBytes(pngBytes);
    Share.shareFiles([file.path], text: "Ramadan Mubarak - Dua for Iftar!");
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF6F0),
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Center(child: Text("Ramadan Mubarak")),
      ),
      body: Center(
        child: Stack(
          children: [
            RepaintBoundary(
              key: _globalKey,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  color: Colors.green,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Arabic Text
                        const Text(
                          "ٱلْحَمْدُ لِلَّهِ ٱلَّذِى أَطْعَمَنَا وَسَقَانَا وَجَعَلَنَا مُسْلِمِينَ",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        // Translation
                        const Text(
                          "تمام تعریفیں اللہ کے لیے ہیں جس نے ہمیں کھلایا، پلایا اور ہمیں مسلمانوں میں سے بنایا۔",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                        const SizedBox(height: 80),
                        // Play & Stop Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // IconButton(
                            //   icon: Icon(
                            //     isPlaying ? Icons.stop : Icons.play_arrow,
                            //     size: 40,
                            //     color: Colors.green,
                            //   ),
                            //   onPressed: isPlaying ? _stopAudio : _playAudio,
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Corner Images
            Positioned(
                top: 20,
                left: 20,
                child: Image.asset('assets/tleft.png', width: 40)),
            Positioned(
                top: 20,
                right: 20,
                child: Image.asset('assets/tright.png', width: 40)),
            Positioned(
                bottom: 20,
                left: 20,
                child: Image.asset('assets/bleft.png', width: 40)),
            Positioned(
                bottom: 20,
                right: 20,
                child: Image.asset('assets/bright.png', width: 40)),

            // Share Icon (Top Left)
            Positioned(
              bottom: 40,
              left: 20,
              child: IconButton(
                icon: const Icon(Icons.share, size: 40, color: Colors.white),
                onPressed: _shareCard,
              ),
            ),

            // Heart Icon (Bottom Right)
            Positioned(
              bottom: 40,
              right: 20,
              child: IconButton(
                icon: Icon(Icons.favorite,
                    size: 40, color: isLiked ? Colors.red : Colors.white),
                onPressed: () {
                  setState(() {
                    isLiked = !isLiked;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DuaScreen4 extends StatefulWidget {
  const DuaScreen4({super.key});

  @override
  State<DuaScreen4> createState() => _DuaScreen4State();
}

class _DuaScreen4State extends State<DuaScreen4> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  bool isLiked = false;
  final GlobalKey _globalKey = GlobalKey();

  void _playAudio() async {
    await _audioPlayer.play(UrlSource(
        "https://example.com/audio.mp3")); // Replace with actual audio URL
    setState(() {
      isPlaying = true;
    });
  }

  void _stopAudio() async {
    await _audioPlayer.stop();
    setState(() {
      isPlaying = false;
    });
  }

  Future<void> _shareCard() async {
    RenderRepaintBoundary boundary =
        _globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    var image = await boundary.toImage();
    var byteData = await image.toByteData(format: ImageByteFormat.png);
    var pngBytes = byteData!.buffer.asUint8List();

    // Save & Share
    final tempDir = await getTemporaryDirectory();
    final file =
        await File('${tempDir.path}/dua_card.png').writeAsBytes(pngBytes);
    Share.shareFiles([file.path], text: "Ramadan Mubarak - Dua for Iftar!");
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF6F0),
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Center(child: Text("Ramadan Mubarak")),
      ),
      body: Center(
        child: Stack(
          children: [
            RepaintBoundary(
              key: _globalKey,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  color: Colors.green,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Arabic Text
                        const Text(
                          "وَبِصَوْمِ غَدٍ نَّوَيْتُ مِنْ شَهْرِ رَمَضَانَ",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        // Translation
                        const Text(
                          "اور میں نے رمضان کے مہینے کے کل کے روزے کی نیت کی۔",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                        const SizedBox(height: 80),
                        // Play & Stop Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // IconButton(
                            //   icon: Icon(
                            //     isPlaying ? Icons.stop : Icons.play_arrow,
                            //     size: 40,
                            //     color: Colors.green,
                            //   ),
                            //   onPressed: isPlaying ? _stopAudio : _playAudio,
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Corner Images
            Positioned(
                top: 20,
                left: 20,
                child: Image.asset('assets/tleft.png', width: 40)),
            Positioned(
                top: 20,
                right: 20,
                child: Image.asset('assets/tright.png', width: 40)),
            Positioned(
                bottom: 20,
                left: 20,
                child: Image.asset('assets/bleft.png', width: 40)),
            Positioned(
                bottom: 20,
                right: 20,
                child: Image.asset('assets/bright.png', width: 40)),

            // Share Icon (Top Left)
            Positioned(
              bottom: 40,
              left: 20,
              child: IconButton(
                icon: const Icon(Icons.share, size: 40, color: Colors.white),
                onPressed: _shareCard,
              ),
            ),

            // Heart Icon (Bottom Right)
            Positioned(
              bottom: 40,
              right: 20,
              child: IconButton(
                icon: Icon(Icons.favorite,
                    size: 40, color: isLiked ? Colors.red : Colors.white),
                onPressed: () {
                  setState(() {
                    isLiked = !isLiked;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DuaScreen5 extends StatefulWidget {
  const DuaScreen5({super.key});

  @override
  State<DuaScreen5> createState() => _DuaScreen5State();
}

class _DuaScreen5State extends State<DuaScreen5> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  bool isLiked = false;
  final GlobalKey _globalKey = GlobalKey();

  void _playAudio() async {
    await _audioPlayer.play(UrlSource(
        "https://example.com/audio.mp3")); // Replace with actual audio URL
    setState(() {
      isPlaying = true;
    });
  }

  void _stopAudio() async {
    await _audioPlayer.stop();
    setState(() {
      isPlaying = false;
    });
  }

  Future<void> _shareCard() async {
    RenderRepaintBoundary boundary =
        _globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;
    var image = await boundary.toImage();
    var byteData = await image.toByteData(format: ImageByteFormat.png);
    var pngBytes = byteData!.buffer.asUint8List();

    // Save & Share
    final tempDir = await getTemporaryDirectory();
    final file =
        await File('${tempDir.path}/dua_card.png').writeAsBytes(pngBytes);
    Share.shareFiles([file.path], text: "Ramadan Mubarak - Dua for Iftar!");
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF6F0),
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Center(child: Text("Ramadan Mubarak")),
      ),
      body: Center(
        child: Stack(
          children: [
            RepaintBoundary(
              key: _globalKey,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Card(
                  color: Colors.green,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Arabic Text
                        const Text(
                          "أَفْطَرَ عِنْدَكُمُ الصَّائِمُونَ، وَأَكَلَ طَعَامَكُمُ الْأَبْرَارُ، وَصَلَّتْ عَلَيْكُمُ الْمَلَائِكَةُ",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 24, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        // Translation
                        const Text(
                          "تمہارے پاس روزہ داروں نے افطار کیا، نیک لوگوں نے تمہارا کھانا کھایا، اور فرشتوں نے تمہارے لیے دعا کی۔",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                        const SizedBox(height: 80),
                        // Play & Stop Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // IconButton(
                            //   icon: Icon(
                            //     isPlaying ? Icons.stop : Icons.play_arrow,
                            //     size: 40,
                            //     color: Colors.green,
                            //   ),
                            //   onPressed: isPlaying ? _stopAudio : _playAudio,
                            // ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Corner Images
            Positioned(
                top: 20,
                left: 20,
                child: Image.asset('assets/tleft.png', width: 40)),
            Positioned(
                top: 20,
                right: 20,
                child: Image.asset('assets/tright.png', width: 40)),
            Positioned(
                bottom: 20,
                left: 20,
                child: Image.asset('assets/bleft.png', width: 40)),
            Positioned(
                bottom: 20,
                right: 20,
                child: Image.asset('assets/bright.png', width: 40)),

            // Share Icon (Top Left)
            Positioned(
              bottom: 40,
              left: 20,
              child: IconButton(
                icon: const Icon(Icons.share, size: 40, color: Colors.white),
                onPressed: _shareCard,
              ),
            ),

            // Heart Icon (Bottom Right)
            Positioned(
              bottom: 40,
              right: 20,
              child: IconButton(
                icon: Icon(Icons.favorite,
                    size: 40, color: isLiked ? Colors.red : Colors.white),
                onPressed: () {
                  setState(() {
                    isLiked = !isLiked;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

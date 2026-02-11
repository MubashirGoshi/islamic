import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Surat103 extends StatefulWidget {
  const Surat103({super.key});

  @override
  State<Surat103> createState() => _Surat103State();
}

class _Surat103State extends State<Surat103> {
  List<List<String>>? verseChunks;
  String? surahName;
  String? bismillah;
  String? endSymbol;

  @override
  void initState() {
    super.initState();
    loadSurahData();
  }

  Future<void> loadSurahData() async {
    String jsonString =
        await rootBundle.loadString('assets/surah_quran103.json');
    Map<String, dynamic> jsonData = jsonDecode(jsonString);
    Map<String, dynamic> surah = jsonData['surahs'][0];

    List<String> verses = List<String>.from(surah['verses']);
    List<List<String>> chunks = [];

    int chunkSize = 15;
    for (int i = 0; i < verses.length; i += chunkSize) {
      chunks.add(verses.sublist(
          i, (i + chunkSize > verses.length) ? verses.length : i + chunkSize));
    }

    setState(() {
      surahName = surah['name'];
      bismillah = surah['bismillah'];
      endSymbol = surah['endSymbol'];
      verseChunks = chunks;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.brown.shade200,
                  Color.fromARGB(255, 229, 255, 137)
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text("15 Line Quran",
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          centerTitle: true,
        ),
        body: verseChunks == null
            ? Center(child: CircularProgressIndicator())
            : ListView.builder(
                padding: const EdgeInsets.all(8.0),
                itemCount: verseChunks!.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.grey.shade900,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.all(16),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              if (index == 0) ...[
                                Text(
                                  surahName!,
                                  style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  bismillah!,
                                  style: TextStyle(
                                      color: Colors.green,
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 12),
                              ],
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  verseChunks![index].join(' '),
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontFamily: 'Amiri'),
                                  textAlign: TextAlign.right,
                                  textDirection: TextDirection.rtl,
                                ),
                              ),
                              if (index == verseChunks!.length - 1) ...[
                                SizedBox(height: 8),
                                Text(
                                  endSymbol!,
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ],
                          ),
                        ),

                        // Four Corner Images
                        Positioned(
                            top: 0,
                            left: 0,
                            child: cornerImage('assets/tleft.png')),
                        Positioned(
                            top: 0,
                            right: 0,
                            child: cornerImage('assets/tright.png')),
                        Positioned(
                            bottom: 0,
                            left: 0,
                            child: cornerImage('assets/bleft.png')),
                        Positioned(
                            bottom: 0,
                            right: 0,
                            child: cornerImage('assets/bright.png')),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }

  Widget cornerImage(String asset) {
    return Image.asset(
      asset,
      width: 40,
      height: 40,
      color: Colors.white,
    );
  }
}

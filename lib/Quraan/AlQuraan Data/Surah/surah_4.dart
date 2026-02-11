import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Surah4 extends StatefulWidget {
  const Surah4({super.key});

  @override
  State<Surah4> createState() => _Surah4State();
}

class _Surah4State extends State<Surah4> {
  List<Map<String, dynamic>> surahData = [];

  @override
  void initState() {
    super.initState();
    loadSurahData();
  }

  Future<void> loadSurahData() async {
    try {
      String jsonString = await rootBundle.loadString('assets/surah_4.json');

      // Use compute to parse JSON in a separate isolate (prevents UI freeze)
      List<Map<String, dynamic>> parsedData =
          await compute(parseJson, jsonString);

      setState(() {
        surahData = parsedData;
      });
    } catch (e) {
      print("Error loading Surah data: $e");
    }
  }

// Function to parse JSON in a separate isolate
  static List<Map<String, dynamic>> parseJson(String jsonString) {
    return List<Map<String, dynamic>>.from(json.decode(jsonString));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "سورۃ النساء",
          style: TextStyle(
            fontFamily: 'arab quran islamic 140',
          ),
        ),
        backgroundColor: Colors.green.shade900,
        centerTitle: true,
        actions: [
          IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.settings,
                color: Colors.white,
              )),
        ],
      ),
      body: surahData.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  // Green Card
                  Card(
                    color: Colors.green.shade900,
                    margin: const EdgeInsets.all(8),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Text(
                            "سورۃ النساء",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'arab quran islamic 140',
                            ),
                          ),
                          const SizedBox(height: 30),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 30,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white),
                                  child: const Text("Translation",
                                      style: TextStyle(color: Colors.black)),
                                ),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                height: 30,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white),
                                  child: const Text("Tafseer",
                                      style: TextStyle(color: Colors.black)),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          // Bismillah and Translation in one row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Expanded(
                                child: Text(
                                  "شروع الله کے نام سے جو بڑامہربان اور نہایت رحم کرنے والا ہے۔",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontFamily: 'Jameel Noori Nastaleeq',
                                  ),
                                  textAlign: TextAlign.left,
                                  maxLines: 2,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontFamily: 'arab quran islamic 140',
                                  ),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Surah Content Cards
                  ...surahData.map((item) => surahCard(item)).toList(),
                ],
              ),
            ),
    );
  }

  Widget surahCard(Map<String, dynamic> data) {
    return Card(
      color: Colors.grey.shade900,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.more_vert, color: Colors.white),
                Row(
                  children: [
                    SizedBox(
                      height: 30,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green),
                        child: const Text("Translation",
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      height: 30,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green),
                        child: const Text("Tafseer",
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Arabic and Urdu Text
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        data['arabic'],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'arab quran islamic 140',
                        ),
                        textAlign: TextAlign.right,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        data['urdu'],
                        style: const TextStyle(
                          color: Colors.green,
                          fontSize: 16,
                          fontFamily: 'Jameel Noori Nastaleeq',
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Share Icon at Bottom-Left Corner
            Align(
              alignment: Alignment.bottomLeft,
              child: IconButton(
                onPressed: () {
                  // Handle sharing logic
                },
                icon: const Icon(Icons.share, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

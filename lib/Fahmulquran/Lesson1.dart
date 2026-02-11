import 'dart:convert';

import 'package:flutter/material.dart';

class Lesson1 extends StatefulWidget {
  const Lesson1({super.key});

  @override
  State<Lesson1> createState() => _Lesson1State();
}

class _Lesson1State extends State<Lesson1> {
  // JSON data as a string
  final String lessonJson = '''
  [
    {
      "number": "1",
      "arabic": "حم",
      "transliteration": "حا، میم",
      "translation": "Ha, Meem."
    },
    {
      "number": "2",
      "arabic": "س",
      "transliteration": "سین",
      "translation": "Seen."
    },
    {
      "number": "3",
      "arabic": "ع",
      "transliteration": "عین",
      "translation": "Ayn."
    }
  ]
  ''';

  late List<Map<String, String>> lessonData;

  @override
  void initState() {
    super.initState();
    // Decode the JSON string into a list of maps
    lessonData = List<Map<String, String>>.from(json.decode(lessonJson));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            // Handle back button action
          },
        ),
        title: const Center(
          child: Text(
            'Lesson No.1',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Center(
              child: TextButton(
                onPressed: () {
                  // Handle "Take Test" button action
                },
                child: const Text(
                  'TAKE TEST',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          // Use ListView.builder to generate multiple cards dynamically
          Expanded(
            child: ListView.builder(
              itemCount: lessonData.length,
              itemBuilder: (context, index) {
                final data = lessonData[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 8.0),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    elevation: 8,
                    color: Colors.grey[900],
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            data['number']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            data['arabic']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontFamily: 'Arabic', // Use an Arabic font here
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            data['transliteration']!,
                            style: const TextStyle(
                              color: Colors.green,
                              fontSize: 20,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            data['translation']!,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.search,
                                    color: Colors.green),
                                onPressed: () {
                                  // Handle search action
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.play_arrow,
                                    color: Colors.green),
                                onPressed: () {
                                  // Handle play action
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.description,
                                    color: Colors.green),
                                onPressed: () {
                                  // Handle description action
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Container(
            color: Colors.green,
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.refresh, color: Colors.white),
                      onPressed: () {
                        // Handle refresh action
                      },
                    ),
                    const Text(
                      '1',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
                IconButton(
                  icon: const Icon(Icons.play_arrow, color: Colors.white),
                  onPressed: () {
                    // Handle play action
                  },
                ),
                Column(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.repeat, color: Colors.white),
                      onPressed: () {
                        // Handle repeat action
                      },
                    ),
                    const Text(
                      '1',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

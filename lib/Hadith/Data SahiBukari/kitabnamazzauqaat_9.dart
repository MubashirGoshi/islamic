import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

class Kitabnamazzauqaat9 extends StatefulWidget {
  const Kitabnamazzauqaat9({super.key});

  @override
  State<Kitabnamazzauqaat9> createState() => _Kitabnamazzauqaat9State();
}

class _Kitabnamazzauqaat9State extends State<Kitabnamazzauqaat9> {
  List<dynamic> hadeesList = [];

  @override
  void initState() {
    super.initState();
    _loadHadeesData();
  }

  Future<void> _loadHadeesData() async {
    final String response = await rootBundle
        .loadString('assets/sahibukari_9.json'); // Load JSON file
    final List<dynamic> data = json.decode(response);
    setState(() {
      hadeesList = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade800, // Card background color
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green, Colors.blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: AppBar(
              title: const Text(
                '82 Hadees Found',
                style: TextStyle(fontSize: 20),
              ),
              centerTitle: true,
              backgroundColor:
                  Colors.transparent, // Make background transparent
              elevation: 0, // Optional: Removes shadow for cleaner gradient
              actions: [
                IconButton(
                  onPressed: () {
                    // Add search functionality here
                  },
                  icon: const Icon(Icons.search),
                ),
              ],
            ),
          ),
        ),
        body: hadeesList.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: hadeesList.length,
                itemBuilder: (context, index) {
                  final item = hadeesList[index];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade800, // Card background color
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Hadees # ${item['hadees_number']}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['hadees_text'],
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              fontSize: 20,
                              color: Colors.green,
                              fontFamily: 'NotoNaskhArabic',
                            ),
                          ),
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.only(right: 190),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Book: ${item['book']}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  'Status: ${item['status']}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                onPressed: () {
                                  // Add share functionality
                                  final String content =
                                      'Hadees # ${item['hadees_number']}\n'
                                      '${item['hadees_text']}\n\n'
                                      'Book: ${item['book']}\n'
                                      'Status: ${item['status']}';
                                  Share.share(content);
                                },
                                icon: const Icon(Icons.share),
                                color: Colors.green,
                              ),
                              IconButton(
                                onPressed: () {
                                  // Add play functionality
                                },
                                icon: const Icon(Icons.play_arrow),
                                color: Colors.green,
                              ),
                              IconButton(
                                onPressed: () {
                                  // Add more functionality
                                },
                                icon: const Icon(Icons.more_vert),
                                color: Colors.white,
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

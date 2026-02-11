import 'package:flutter/material.dart';
import 'package:islam/Quraan/alquraan.dart';
import 'package:islam/Quraan/fahmulquraan.dart';
import 'package:islam/Quraan/fifteenlinequraat.dart';
import 'package:islam/Quraan/recitations.dart';
import 'package:islam/Quraan/subject.dart';
import 'package:islam/Quraan/understandquran.dart';
import 'package:islam/Quraan/wordbyword.dart';
import 'package:islam/bottomnaviagtionscreen/Social.dart';
import 'package:url_launcher/url_launcher.dart';

class Quranapp extends StatelessWidget {
  const Quranapp({super.key});

  @override
  Widget build(BuildContext context) {
    // List of images and names
    final List<Map<String, String>> items = [
      {"image": "assets/qurans.png", "name": "AL Quran"},
      {"image": "assets/quran.png", "name": "Quran With Tarjuma"},
      // {"image": "assets/quran.png", "name": "Word By Word Quran"},
      //{"image": "assets/books.png", "name": "Recitation"},
      //{"image": "assets/quran.png", "name": "Subjects"},
      //{"image": "assets/learning.png", "name": "Understand Quran"},
      //{"image": "assets/koran.png", "name": "Fahm Ul Quran"},
      //{"image": "assets/sticky-notes.png", "name": "Shared Notes"},
      {"image": "assets/quraan.png", "name": "Qaida"},

      // {"image": "assets/capp.png", "name": "Free Quran Education"},
      // {"image": "assets/nabi.png", "name": "Seerat un Nabi"},
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),

                // First Container with Yellow Border and Corner Images
                Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AlQuraan()),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        height: 140,
                        decoration: BoxDecoration(
                          color: Colors.grey[850],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white,
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 5,
                              spreadRadius: 2,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(left: 50.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "القرآن الكريم",
                                      style: TextStyle(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15, vertical: 2),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                          ),
                                        ),
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    AlQuraan()),
                                          );
                                        },
                                        child: const Text(
                                          "Read Quran",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 140,
                              width: 140,
                              child: Image.asset(
                                'assets/child.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(width: 16),
                          ],
                        ),
                      ),
                    ),

                    // Corner Images
                    Positioned(
                      top: 5,
                      left: 5,
                      child: Image.asset(
                        'assets/tleft.png',
                        width: 28,
                        height: 28,
                        color: Colors.green,
                      ),
                    ),
                    Positioned(
                      top: 5,
                      right: 5,
                      child: Image.asset(
                        'assets/tright.png',
                        width: 28,
                        height: 28,
                        color: Colors.green,
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      left: 8,
                      child: Image.asset(
                        'assets/bleft.png',
                        width: 28,
                        height: 28,
                        color: Colors.green,
                      ),
                    ),
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Image.asset(
                        'assets/bright.png',
                        width: 28,
                        height: 28,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Bottom Containers: Full-width Cards with Four Corner Images
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length, // Total containers based on the list
                  itemBuilder: (context, index) {
                    final item = items[index]; // Get the data for each item
                    return GestureDetector(
                      onTap: () {
                        if (item['name'] == "Quran With Tarjuma") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const AlQuraan(),
                            ),
                          );
                        } else if (item['name'] == "AL Quran") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const linefifteenquran(),
                            ),
                          );
                        } else if (item['name'] == "Fahm Ul Quran") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const FahmulQuraan(),
                            ),
                          );
                        } else if (item['name'] == "Recitation") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Recitations(),
                            ),
                          );
                        } else if (item['name'] == "Subjects") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Subject(),
                            ),
                          );
                        } else if (item['name'] == "Understand Quran") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const UnderstandQuran(),
                            ),
                          );
                        } else if (item['name'] == "Word By Word Quran") {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const WordByWord(),
                            ),
                          );
                        } else if (item['name'] == "Free Quran Education") {
                          //_launchPlayStore();
                        } else if (item['name'] == "Qaida") {
                          //_launchPlayStore();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SocialLive(),
                            ),
                          );
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: Stack(
                          children: [
                            Container(
                              width: double.infinity,
                              height: 100,
                              decoration: BoxDecoration(
                                color: Colors.grey[850],
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: const Color.fromARGB(
                                      255, 246, 255, 246), // Green border
                                  width: 1,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 5,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 3),
                                  )
                                ],
                              ),
                              child: Row(
                                children: [
                                  // Text on the left
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Text(
                                        item['name']!,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                  // Image on the right
                                  Padding(
                                    padding: const EdgeInsets.all(20.0),
                                    child: Image.asset(item['image']!,
                                        height: 40,
                                        width: 40,
                                        fit: BoxFit.contain,
                                        color: Colors.white),
                                  ),
                                ],
                              ),
                            ),

                            // Corner Images
                            Positioned(
                              top: 5,
                              left: 5,
                              child: Image.asset(
                                'assets/tleft.png',
                                width: 30,
                                height: 30,
                                color: Colors.green,
                              ),
                            ),
                            Positioned(
                              top: 5,
                              right: 5,
                              child: Image.asset(
                                'assets/tright.png',
                                width: 30,
                                height: 30,
                                color: const Color.fromARGB(255, 0, 231, 8),
                              ),
                            ),
                            Positioned(
                              bottom: 5,
                              left: 5,
                              child: Image.asset(
                                'assets/bleft.png',
                                width: 30,
                                height: 30,
                                color: Colors.green,
                              ),
                            ),
                            Positioned(
                              bottom: 5,
                              right: 5,
                              child: Image.asset(
                                'assets/bright.png',
                                width: 30,
                                height: 30,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _launchPlayStore() async {
    const url = 'https://youtube.com/@freequraneducation?si=zes0HJ2Wxusm8HO5';

    // Ensure that the URL is a valid Uri
    final Uri uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not open the Play Store.';
    }
  }
}

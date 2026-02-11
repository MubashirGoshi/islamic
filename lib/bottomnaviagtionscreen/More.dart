import 'package:flutter/material.dart';
import 'package:islam/MoreScreen/Qibla.dart';
import 'package:islam/MoreScreen/Ramzaan.dart';
import 'package:islam/MoreScreen/Supplication.dart';
import 'package:islam/MoreScreen/Tasbeeh.dart';
import 'package:islam/MoreScreen/allhaname.dart';
import 'package:islam/MoreScreen/flashes.dart';
import 'package:islam/MoreScreen/prayertiming.dart';
import 'package:islam/MoreScreen/pronunction.dart';
import 'package:islam/MoreScreen/shahadat.dart';

class MoreDart extends StatelessWidget {
  final List<Map<String, dynamic>> cardData = [
    {"title": "Salah Tracker", "image": "assets/salah.png"},
    // {"title": "Flashes", "image": "assets/flashes.png"},
    {"title": "Ramadan Kareem", "image": "assets/ramadan.png"},
    //  {"title": "BroadCast", "image": "assets/broadcast.png"},
    {"title": "Prayer Time", "image": "assets/prayertime.png"},
    //   {"title": "Share Greetings", "image": "assets/greeting.png"},
    {"title": "Allah Names", "image": "assets/allah.png"},
    {"title": "Qibla Direction", "image": "assets/qibla.png"},
    //  {"title": "Supplication", "image": "assets/suuplication.png"},
    {"title": "Tasbeeh", "image": "assets/tasbih.png"},
    //  {"title": "Pronunction", "image": "assets/pronuntio.png"},
    {"title": "Shahadat", "image": "assets/shahadat.png"},
  ];

  void showSalahDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Salah Tracker Tutorial"),
          content:
              Text("Do you want to watch a video tutorial for Salah Tracker?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("YES"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("NO"),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("DON'T REMIND ME AGAIN"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: cardData.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                if (cardData[index]["title"] == "Flashes") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => FlashesScreen(),
                    ),
                  );
                } else if (cardData[index]["title"] == "Salah Tracker") {
                  showSalahDialog(context);
                } else if (cardData[index]["title"] == "Qibla Direction") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => QiblahScreen()),
                  );
                } else if (cardData[index]["title"] == "Prayer Time") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PrayerTiming()),
                  );
                } else if (cardData[index]["title"] == "Ramadan Kareem") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Ramzaan()),
                  );
                } else if (cardData[index]["title"] == "Tasbeeh") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => TasbeehMore()),
                  );
                } else if (cardData[index]["title"] == "Shahadat") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Shahadat()),
                  );
                } else if (cardData[index]["title"] == "Pronunction") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Pronunciation()),
                  );
                } else if (cardData[index]["title"] == "Allah Names") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => AllahNamesScreen()),
                  );
                } else if (cardData[index]["title"] == "Supplication") {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Supplication()),
                  );
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: SizedBox(
                  height: 100,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white, // Set the border color
                        width: 1.0, // Set the border width
                      ),
                      borderRadius: BorderRadius.circular(
                          14), // Match this with the Card's border radius
                    ),
                    child: Card(
                      color: Colors.grey[850],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4.0,
                      child: Stack(
                        children: [
                          Positioned(
                            top: 5,
                            left: 5,
                            child: Image.asset(
                              "assets/tleft.png",
                              width: 40,
                              height: 40,
                              color: Colors.green,
                            ),
                          ),
                          Positioned(
                            top: 2,
                            right: 5,
                            child: Image.asset(
                              "assets/tright.png",
                              width: 40,
                              height: 40,
                              color: Colors.green,
                            ),
                          ),
                          Positioned(
                            bottom: 5,
                            left: 5,
                            child: Image.asset(
                              "assets/bleft.png",
                              width: 40,
                              height: 40,
                              color: Colors.green,
                            ),
                          ),
                          Positioned(
                            bottom: 2,
                            right: 5,
                            child: Image.asset(
                              "assets/bright.png",
                              width: 30,
                              height: 30,
                              color: Colors.green,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Row(
                              children: [
                                // Text on the left
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 10),
                                    child: Text(
                                      cardData[index]["title"],
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                // Image on the right
                                Padding(
                                  padding: const EdgeInsets.only(right: 20),
                                  child: Image.asset(
                                    cardData[index]["image"],
                                    width: 70,
                                    height: 70,
                                    fit: BoxFit.contain,
                                    color: Colors.white,
                                    // Ensures proper scaling
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

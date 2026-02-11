import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islam/Hadith/abu_dawood.dart';
import 'package:islam/Hadith/ibnmaja.dart';
import 'package:islam/Hadith/masnid_ahmad.dart';
import 'package:islam/Hadith/sahi_bukari.dart';
import 'package:islam/Hadith/sahim_muslim.dart';
import 'package:islam/Hadith/silsila.dart';
import 'package:islam/Hadith/sun_nasahi.dart';
import 'package:islam/Hadith/termize.dart';

class HadithApp extends StatefulWidget {
  const HadithApp({super.key});

  @override
  State<HadithApp> createState() => _HadithAppState();
}

class _HadithAppState extends State<HadithApp> {
  final List<Map<String, String>> hadiths = [
    {'title': 'صحیح بخاری', 'subtitle': 'Sahih Bukhari'},
    {'title': 'صحیح مسلم', 'subtitle': 'Sahih Muslim'},
    {'title': 'جامع ترمذی', 'subtitle': 'Jami at-Tirmidhi'},
    {'title': 'سنن ابو داؤد', 'subtitle': 'Sunan Abu Dawood'},
    {'title': 'سنن نسائی', 'subtitle': 'Sunan an-Nasa\'i'},
    {'title': 'سنن ابن ماجہ', 'subtitle': 'Sunan Ibn Majah'},
    {'title': 'السیلسلہ', 'subtitle': 'Al-Silsilah'},
    {'title': 'مسند احمد', 'subtitle': 'Musnad Ahmad'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: ListView.builder(
          itemCount: hadiths.length,
          itemBuilder: (context, index) {
            final hadith = hadiths[index];
            return GestureDetector(
              onTap: () {
                // Navigate to the appropriate screen based on the card clicked
                if (hadith['subtitle'] == 'Sahih Bukhari') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SahiBukari()),
                  );
                } else if (hadith['subtitle'] == 'Sahih Muslim') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SahihMuslim(),
                    ),
                  );
                } else if (hadith['subtitle'] == 'Jami at-Tirmidhi') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Termize(),
                    ),
                  );
                } else if (hadith['subtitle'] == 'Sunan Abu Dawood') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AbuDawood(),
                    ),
                  );
                } else if (hadith['subtitle'] == 'Sunan an-Nasa\'i') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SunNasahi(),
                    ),
                  );
                } else if (hadith['subtitle'] == 'Sunan Ibn Majah') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Ibnmaja(),
                    ),
                  );
                } else if (hadith['subtitle'] == 'Al-Silsilah') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Silsila()),
                  );
                } else if (hadith['subtitle'] == 'Musnad Ahmad') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MasnidAhmad()),
                  );
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Stack(
                  children: [
                    Card(
                      color: Colors.grey[850],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        side: const BorderSide(color: Colors.white, width: 1),
                      ),
                      elevation: 4.0,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(30.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                hadith['subtitle']!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                hadith['title']!,
                                style: GoogleFonts.notoNastaliqUrdu(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                                textAlign: TextAlign.right,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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
      ),
    );
  }
}

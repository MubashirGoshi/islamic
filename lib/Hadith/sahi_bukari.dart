import 'package:flutter/material.dart';
import 'package:islam/Hadith/Data%20SahiBukari/KitabWahi.dart';
import 'package:islam/Hadith/Data%20SahiBukari/aimaanbayan_2.dart';
import 'package:islam/Hadith/Data%20SahiBukari/kitabazaan.dart';
import 'package:islam/Hadith/Data%20SahiBukari/kitabgusaal_5.dart';
import 'package:islam/Hadith/Data%20SahiBukari/kitabhayz_6.dart';
import 'package:islam/Hadith/Data%20SahiBukari/kitabilam_3.dart';
import 'package:islam/Hadith/Data%20SahiBukari/kitabnamaz_8.dart';
import 'package:islam/Hadith/Data%20SahiBukari/kitabnamazzauqaat_9.dart';
import 'package:islam/Hadith/Data%20SahiBukari/kitabtamim_7.dart';
import 'package:islam/Hadith/Data%20SahiBukari/kitabwajoo_4.dart';

class SahiBukari extends StatefulWidget {
  const SahiBukari({super.key});

  @override
  State<SahiBukari> createState() => _SahiBukariState();
}

class _SahiBukariState extends State<SahiBukari> {
  // Expanded data for list
  final List<Map<String, String>> kitabList = [
    {'title': 'کتاب وحی کے بیان میں  ', 'range': '[1 - 7]'},
    {'title': 'کتاب: ایمان کا بیان', 'range': '[8 - 58]'},
    {'title': 'کتاب علم کے بیان میں', 'range': '[59 - 134]'},
    {'title': 'کتاب وضو کے بیان میں ', 'range': '[135 - 247]'},
    {'title': 'کتاب غسل کے احکام و مسائل', 'range': '[248 - 293]'},
    {'title': 'کتاب حیض کے احکام و مسائل', 'range': '[294 - 333]'},
    {'title': 'کتاب تیمّم کے احکام و مسائل', 'range': '[334 - 348]'},
    {'title': 'کتاب نماز کے احکام و مسائل   ', 'range': '[349 - 520]'},
    {'title': 'کتاب اوقات نماز کے بیان میں   ', 'range': '[521 - 602]'},
    {'title': 'کتاب اذان کے مسائل کے بیان میں   ', 'range': '[603 - 734]'},
    {'title': 'کتاب اذان کے مسائل کے بیان میں ', 'range': '[0 - 92]'},
    {'title': 'کتاب جمعہ کے بیان میں', 'range': '[93 - 533]'},
    {'title': '  کتاب نماز خوف کا بیان', 'range': '[534 - 678]'},
    {'title': 'کتاب عیدین کے مسائل کے بیان میں ', 'range': '[679 - 836]'},
    {'title': '    کتاب نماز وتر کے مسائل میں ', 'range': '[837 - 1160]'},
    {'title': 'کتاب سجود قران کے مسائل', 'range': '[1161 - 1300]'},
    {'title': 'کتاب نماز تہجد کا بیان ', 'range': '[1301 - 1415]'},
    {'title': 'کتاب نماز کے احکام و مسائل   ', 'range': '[1416 - 1500]'},
    {'title': 'مکہ مدینہ میں نماز کی فضیلت  ', 'range': '[1501 - 1600]'},
    {'title': ' کتاب نماز کے کام کے بارے میں   ', 'range': '[1601 - 1750]'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: Colors.grey[850],
      appBar: AppBar(
        title: const Text(
          'صحیح بخاری',
          style: TextStyle(fontFamily: 'Roboto', fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 201, 175, 90), // Light Amber
                Color.fromARGB(255, 255, 163, 3), // Darker Amber
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Search functionality
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              // Settings functionality
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: kitabList.length,
        itemBuilder: (context, index) {
          final kitab = kitabList[index];
          return Stack(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade800, // Card background color
                  border:
                      Border.all(color: Colors.white, width: 1), // White border
                  borderRadius: BorderRadius.circular(8), // Rounded corners
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Text(
                      '${index + 1}', // 1-based indexing
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(
                    kitab['title']!,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 18,
                      fontFamily: 'NotoNaskhArabic',
                      color: Colors.white,
                    ),
                  ),
                  subtitle: Text(
                    kitab['range']!,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                  onTap: () {
                    if (kitab['title'] == 'کتاب وحی کے بیان میں  ') {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => KitabWahi()));
                    } else if (kitab['title'] == 'کتاب: ایمان کا بیان') {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Aimaanbayan2()));
                    } else if (kitab['title'] == 'کتاب علم کے بیان میں') {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Kitabilam3()));
                    } else if (kitab['title'] == 'کتاب وضو کے بیان میں ') {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Kitabwajoo4()));
                    } else if (kitab['range'] == '[248 - 293]') {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Kitabgusaal5()));
                    } else if (kitab['range'] == '[294 - 333]') {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) => Kitabhayz()));
                    } else if (kitab['range'] == '[334 - 348]') {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Kitabtamim7()));
                    } else if (kitab['range'] == '[349 - 520]') {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Kitabnamaz8s()));
                    } else if (kitab['range'] == '[521 - 602]') {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Kitabnamazzauqaat9()));
                    } else if (kitab['range'] == '[603 - 734]') {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Kitabazaan()));
                    }
                  },
                ),
              ),
              Positioned(
                top: 9,
                left: 14,
                child: Image.asset(
                  'assets/tleft.png',
                  width: 30,
                  height: 30,
                  color: const Color.fromARGB(255, 5, 233, 12),
                ),
              ),
              Positioned(
                top: 9,
                right: 14,
                child: Image.asset(
                  'assets/tright.png',
                  width: 25,
                  height: 25,
                  color: const Color.fromARGB(255, 5, 233, 22),
                ),
              ),
              Positioned(
                bottom: 9,
                left: 14,
                child: Image.asset(
                  'assets/bleft.png',
                  width: 25,
                  height: 25,
                  color: const Color.fromARGB(255, 5, 233, 22),
                ),
              ),
              Positioned(
                bottom: 9,
                right: 14,
                child: Image.asset(
                  'assets/bright.png',
                  width: 25,
                  height: 25,
                  color: const Color.fromARGB(255, 5, 233, 22),
                ),
              ),
            ],
          );
        },
      ),
    ));
  }
}

import 'package:flutter/material.dart';
import 'package:islam/Hadith/Data%20JammahTermzi/kitabtahirat.dart';

class Termize extends StatefulWidget {
  const Termize({super.key});

  @override
  State<Termize> createState() => _TermizeState();
}

class _TermizeState extends State<Termize> {
  final List<Map<String, String>> kitabList = [
    {'title': '   طہارت کے احکام و مسائل', 'range': '[1 - 148]'},
    {'title': 'کتاب:  نماز کے احکام و مسائل ', 'range': '[93 - 533]'},
    {
      'title': 'کتاب:  نماز میں سہو و نسیان احکام و مسائل ',
      'range': '[534 - 678]'
    },
    {'title': 'کتاب:     صلاة وتر کے ابوار ', 'range': '[679 - 836]'},
    {'title': 'کتاب: جمعہ کے احکام و مسائل    ', 'range': '[837 - 1160]'},
    {
      'title': 'کتاب: مسجدوں اور نماز کی جگہوں کے احکام',
      'range': '[1161 - 1300]'
    },
    {'title': 'کتاب:  عیدین کے احکام و مسائل', 'range': '[1301 - 1415]'},
    {'title': 'کتاب: سفر کے احکام وسائل', 'range': '[1416 - 1500]'},
    {'title': 'کتاب: روزوں کے احکام و مسائل', 'range': '[1501 - 1600]'},
    {'title': 'کتاب:  حج کے احکام و مسائل', 'range': '[1601 - 1750]'},
    {'title': 'نکاح کے احکاموں مسائل ', 'range': '[0 - 92]'},
    {'title': 'رضایت کے احکام و مسائل', 'range': '[93 - 533]'},
    {'title': '   طلاق اور لاہن کے اقام و مسائل', 'range': '[534 - 678]'},
    {'title': 'خرید و فروخت کے اقام و مسائل ', 'range': '[679 - 836]'},
    {'title': '    شکار کے احکام و مسائل ', 'range': '[837 - 1160]'},
    {'title': 'قربانی کے احکام و مسائل', 'range': '[1161 - 1300]'},
    {'title': 'نظر اور قسم کے احکام و مسائل ', 'range': '[1301 - 1415]'},
    {'title': 'جہاد کے احکام و مسائل   ', 'range': '[1416 - 1500]'},
    {'title': 'فضائل جہاد  ', 'range': '[1501 - 1600]'},
    {'title': ' لباب کے احکام و مسائل   ', 'range': '[1601 - 1750]'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[850],
        appBar: AppBar(
          title: const Text(
            'جامع ترمذی',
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
                  margin:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade800, // Card background color
                    border: Border.all(
                        color: Colors.white, width: 1), // White border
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
                      if (kitab['range'] == '[1 - 148]') {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Kitabtahirat()));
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
      ),
    );
  }
}

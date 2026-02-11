import 'package:flutter/material.dart';

class SunNasahi extends StatefulWidget {
  const SunNasahi({super.key});

  @override
  State<SunNasahi> createState() => _SunNasahiState();
}

class _SunNasahiState extends State<SunNasahi> {
  final List<Map<String, String>> kitabList = [
    {'title': 'طہارت سے متعلق احکام و مسائل', 'range': '[0 - 92]'},
    {
      'title': 'کتاب: پانی کی مختلف اقسام سے متعلق احکام و مسائل',
      'range': '[93 - 533]'
    },
    {
      'title': 'کتاب: غسل اور تمیم سے متعلقہ کام و مسائل',
      'range': '[534 - 678]'
    },
    {'title': 'کتاب: نماز سے متعلق اقامہ مسائل', 'range': '[679 - 836]'},
    {
      'title': 'کتاب:       اوقات نماز سے متعلق احکام و مسائل',
      'range': '[837 - 1160]'
    },
    {
      'title': 'کتاب: مسجدوں اور نماز کی جگہوں کے احکام',
      'range': '[1161 - 1300]'
    },
    {'title': 'کتاب نماز کے ابتدائی احکام و مسائل', 'range': '[0 - 92]'},
    {'title': 'کتاب سہو سے متعلق احکام و مسائل', 'range': '[93 - 533]'},
    {'title': '    کتاب جمعۃ المبارک سے متعلق احکام', 'range': '[534 - 678]'},
    {'title': 'کتاب سفر میں نماز قصر کرنے کے متعلق ', 'range': '[679 - 836]'},
    {'title': 'کتاب روزے سے متعلق احکام و مسائل  ', 'range': '[1501 - 1600]'},
    {
      'title': '    کتاب بارش کی دعا کرنے سے متعلق احکام و مسائل ',
      'range': '[837 - 1160]'
    },
    {'title': ' کتاب نماز خوف سے متعلق اقامہ مسائل', 'range': '[1161 - 1300]'},
    {'title': 'کتاب نماز عیدین کے متعلق مسائل ', 'range': '[1301 - 1415]'},
    {'title': '    وصیت کے احکام و مسائل ', 'range': '[837 - 1160]'},
    {'title': 'وراثت کے احکام و مسائل', 'range': '[1161 - 1300]'},
    {'title': 'وراثت کے احکام و مسائل', 'range': '[1161 - 1300]'},
    {'title': 'جنازے کے احکام و مسائل ', 'range': '[1301 - 1415]'},
    {
      'title': 'کتاب رات کی نفل نماز اور دن کے نوافوں سے متعلق احکام مسائل   ',
      'range': '[1416 - 1500]'
    },
    {'title': 'کتاب روزے سے متعلق احکام و مسائل  ', 'range': '[1501 - 1600]'},
    {
      'title': '            ا کتاب زکوۃ سے متعلق کا موضائع  ',
      'range': '[1601 - 1750]'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[850],
        appBar: AppBar(
          title: const Text(
            'سنن نسائی',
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

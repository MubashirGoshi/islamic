import 'package:flutter/material.dart';

class Ibnmaja extends StatefulWidget {
  const Ibnmaja({super.key});

  @override
  State<Ibnmaja> createState() => _IbnmajaState();
}

class _IbnmajaState extends State<Ibnmaja> {
  final List<Map<String, String>> kitabList = [
    {'title': 'سنت کی اہمیت و فضیلت  ', 'range': '[1 - 390]'},
    {
      'title': 'طہارت اور اس کے احکام و مسائل اور اس کے احکام و مسائل',
      'range': '[391-1160]'
    },
    {'title': '  تمیم کے احکام و مسائل', 'range': '[1161-1197]'},
    {'title': 'صلاۃ کے احکام و مسائل ', 'range': '[1198 - 1249]'},
    {'title': '    اذان کے احکام و مسائل', 'range': '[1250 - 1370]'},
    {'title': 'مساجد اور جماعت کے احکام و مسائل', 'range': '[1371 - 1400]'},
    {'title': 'صلاۃ جنازہ کے احکام و مسائل ', 'range': '[1401 - 1415]'},
    {'title': 'صیام کے احکام و مسائل   ', 'range': '[1416 - 1555]'},
    {'title': ' طلاق کے احکام و مسائل   ', 'range': '[1556 - 1700]'},
    {
      'title': '          قسم اور کفاروں کے احکام و مسائل  ',
      'range': '[1701 - 1720]'
    },
    {'title': 'طلاق کے کاموں مسائل', 'range': '[0 - 92]'},
    {'title': 'قسم اور کفاروں کے کاموں مسائل', 'range': '[93 - 533]'},
    {'title': '   تجارت کے احکام و مسائل', 'range': '[534 - 678]'},
    {'title': 'قضا کے اقام و مسائل ', 'range': '[679 - 836]'},
    {
      'title': '    وصیت کے احکام و مسائ لاحکام و مسائل صدقات',
      'range': '[837 - 1160]'
    },
    {'title': ' غلام کی ازادی کے احکام و مسائل', 'range': '[1161 - 1300]'},
    {'title': 'جنازے کے احکام و مسائل ', 'range': '[1301 - 1415]'},
    {'title': 'حدود کے احکام و مسائل   ', 'range': '[1416 - 1500]'},
    {'title': 'خرید و فروخت کے احکام و مسائل  ', 'range': '[1501 - 1600]'},
    {'title': '            اجارے کے اقامہ مسائل   ', 'range': '[1601 - 1750]'},
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[850],
        appBar: AppBar(
          title: const Text(
            'سنن ابن ماجہ',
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

final List<Map<String, String>> kitabList = [
  {'title': 'مقدمہ صحیح مسلم', 'range': '[0 - 92]'},
  {'title': 'کتاب: ایمان کا بیان', 'range': '[93 - 533]'},
  {'title': 'کتاب: پاکی کا بیان', 'range': '[534 - 678]'},
  {'title': 'کتاب: حیض کا معنی و مفہوم', 'range': '[679 - 836]'},
  {'title': 'کتاب: نماز کے احکام و مسائل', 'range': '[837 - 1160]'},
  {
    'title': 'کتاب: مسجدوں اور نماز کی جگہوں کے احکام',
    'range': '[1161 - 1300]'
  },
  {'title': 'کتاب: نماز جمعہ کا بیان', 'range': '[1301 - 1415]'},
  {'title': 'کتاب: نماز خوف کا بیان', 'range': '[1416 - 1500]'},
  {'title': 'کتاب: عیدین کے احکام', 'range': '[1501 - 1600]'},
  {'title': 'کتاب: زکوٰۃ کے مسائل', 'range': '[1601 - 1750]'},
  {'title': 'کتاب: روزہ کے احکام', 'range': '[1751 - 1900]'},
  {'title': 'کتاب: حج کے مسائل', 'range': '[1901 - 2100]'},
  {'title': 'کتاب: قربانی کے مسائل', 'range': '[2101 - 2200]'},
  {'title': 'کتاب: نکاح کے احکام', 'range': '[2201 - 2300]'},
  {'title': 'کتاب: طلاق کے مسائل', 'range': '[2301 - 2400]'},
  {'title': 'کتاب: معاملات کے احکام', 'range': '[2401 - 2500]'},
  {'title': 'کتاب: جہاد اور غزوات', 'range': '[2501 - 2700]'},
  {'title': 'کتاب: لباس اور زینت کے احکام', 'range': '[2701 - 2800]'},
  {'title': 'کتاب: خواب اور تعبیریں', 'range': '[2801 - 2900]'},
  {'title': 'کتاب: قیامت کی علامات', 'range': '[2901 - 3000]'},
];

@override
Widget build(BuildContext context) {
  return SafeArea(
    child: Scaffold(
      backgroundColor: Colors.grey[850],
      appBar: AppBar(
        title: const Text(
          'Kitab',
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
              Card(
                margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                color: Colors.grey.shade800,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.green,
                    child: Text(
                      '${index + 1}', // Updated to show 1-based indexing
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
                  color: Colors.green,
                ),
              ),
              Positioned(
                top: 9,
                right: 14,
                child: Image.asset(
                  'assets/tright.png',
                  width: 25,
                  height: 25,
                  color: Colors.green,
                ),
              ),
              Positioned(
                bottom: 9,
                left: 14,
                child: Image.asset(
                  'assets/bleft.png',
                  width: 25,
                  height: 25,
                  color: Colors.green,
                ),
              ),
              Positioned(
                bottom: 9,
                right: 14,
                child: Image.asset(
                  'assets/bright.png',
                  width: 25,
                  height: 25,
                  color: Colors.green,
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

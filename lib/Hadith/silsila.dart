import 'package:flutter/material.dart';

class Silsila extends StatefulWidget {
  const Silsila({super.key});

  @override
  State<Silsila> createState() => _SilsilaState();
}

class _SilsilaState extends State<Silsila> {
  final List<Map<String, String>> kitabList = [
    {'title': ' اخلاق نیکی اور صلہ رحمی', 'range': '[0 - 92]'},
    {'title': ' ادب اور اجازت طلب کرنے کا بیان', 'range': '[93 - 533]'},
    {'title': 'اذان اور نماز کا بیان', 'range': '[534 - 678]'},
    {'title': 'ایمان توحید دین اور تقدیر کا بیان', 'range': '[2201 - 2300]'},
    {'title': 'قسم نظر اور کفاروں کا بیان', 'range': '[2301 - 2400]'},
    {
      'title': 'حضرت سعد مونی ٹیم البقر رضی اللہ تعالی عنہ کی حدیث ',
      'range': '[679 - 836]'
    },
    {
      'title': '    حضرت امام حسن کی مراد حضرت امام حسین کی ملاوات',
      'range': '[837 - 1160]'
    },
    {
      'title': '  حضرت عقیل بن ابی طالب رضی اللہ تعالی عنہ کی متعلق',
      'range': '[1161 - 1300]'
    },
    {'title': 'تجارت مزدوری اور زہد کا بیان', 'range': '[2401 - 2500]'},
    {'title': ' توبہ نصیب اور قائد کا بیان', 'range': '[2501 - 2700]'},
    {'title': '    نوافل اور سندوں کے احکام و مسائل', 'range': '[1250 - 1370]'},
    {'title': 'رمضان المبارک کے احکام مسائل', 'range': '[1371 - 1400]'},
    {'title': 'سجدہ تلاوت کے احکام و مسائل ', 'range': '[1401 - 1415]'},
    {'title': 'کتاب سفر میں نماز قصر کرنے کے متعلق ', 'range': '[679 - 836]'},
    {'title': 'وراثت کے احکام و مسائل', 'range': '[1161 - 1300]'},
    {'title': 'جنازے کے احکام و مسائل ', 'range': '[1301 - 1415]'},
    {
      'title': '    کتاب بارش کی دعا کرنے سے متعلق احکام و مسائل ',
      'range': '[837 - 1160]'
    },
    {'title': ' کتاب نماز خوف سے متعلق اقامہ مسائل', 'range': '[1161 - 1300]'},
    {'title': 'کتاب نماز عیدین کے متعلق مسائل ', 'range': '[1301 - 1415]'},
    {'title': 'وتر کے فروعی احکام و مسائل   ', 'range': '[1416 - 1555]'},
    {'title': ' زکوۃ کے احکام و مسائل   ', 'range': '[1556 - 1700]'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[850],
        appBar: AppBar(
          title: const Text(
            'السیلسلہ',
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

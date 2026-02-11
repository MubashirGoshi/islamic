import 'package:flutter/material.dart';
import 'package:islam/MoreScreen/Tasbeeh%20Data/tasbeehfile1.dart';

class TasbeehMore extends StatefulWidget {
  const TasbeehMore({super.key});

  @override
  State<TasbeehMore> createState() => _TasbeehMoreState();
}

class _TasbeehMoreState extends State<TasbeehMore> {
  // List of Tasbeeh data
  final List<Map<String, String>> tasbeehList = [
    {
      'arabicText': 'سُبْحَانَ اللهِ وَبِحَمْدِهِ',
      'urduTranslation': 'پاک ہے اللہ اپنی خوبیوں سمیت۔',
      'color': '0xFF4CAF50', // Green
    },
    {
      'arabicText':
          'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ سُبْحَانَ اللَّهِ الْعَظِيمِ ',
      'urduTranslation':
          'پاک ہے اللہ اپنی خوبیوں سمیت، پاک ہے اللہ بہت عظمت والا۔',
      'color': '0xFF03A9F4', // Blue
    },
    {
      'arabicText':
          ' اَسْتَغْفِرُ اللهَ رَبّى مِنْ كُلِّ ذَنْبِ وَأَتُوبُ إِلَيْهِة',
      'urduTranslation':
          'اترکی اللہ تعالیٰ سے اپنے گناہوں کی معافی چاہتا ہوں جو میرا رب ہے ہر ایک گناہ سے اور اس کی طرف رجوع کرتا ہوں',
      'color': '0xFFFF9800', // Orange
    },
    {
      'arabicText':
          'َاَلْحَمْدُ لِلّٰهِ الَّذِیْ اَحْیَانَا بَعْدَ مَا اَمَاتَنَا، وَ اِلَیْهِ النُّشُوْرُ.',
      'urduTranslation':
          'سب تعریفیں اللہ کے لیے ہیں جس نے ہمیں مار کر زندگی بخش دی، اور (ہم کو) اسی کی طرف اٹھ کر جانا ہے۔',
      'color': '0xFF9C27d0', // Purple
    },
    {
      'arabicText': "اَللّٰهُمَّ لَكَ صُمْتُ، وَعَلٰی رِزْقِكَ اَفْطَرْتُ",
      'urduTranslation':
          "اے اللہ! میں نے تیرے لیے ہی روزہ رکھا، اور تیرے ہی دیے ہوئے رزق پر کھولا۔",
      'color': '0xFFFF9800', // Orange
    },
    {
      'arabicText':
          'َاَللّٰهُمَّ اكْفِنِيْ بِحَلَالِكَ عَنْ حَرَامِكَ وَأَغْنِنِيْ بِفَضْلِكَ عَنْ مّنْ سِوَاكَ',
      'urduTranslation':
          'اے اللہ! حرام سے بچاتے ہوئے اپنے حلال کے ذریعہ تو میری کفایت فرما، اور اپنے فضل کے ذریعہ تو مجھے دوسروں سے بے نیاز کردے۔',
      'color': '0xFF9C2780', // Purple (Fixed)
    },
    {
      'arabicText':
          "رَبِّ اغْفِرْ لِيْ وَتُبْ عَلَيَّ إِنَّكَ أَنْتَ التَّوَّابُ الرَّحِيْمُ",
      'urduTranslation':
          'اے میرے پروردگار! میری مغفرت فرما اور میری توبہ قبول فرما',
      'color': '0xFFFF9800', // Orange
    },
    {
      'arabicText':
          "اَسْتَوْدِعُ اللّٰهَ دِيْنَكَ وَ اَمَانَتَكَ وَ خَوَاتِيْمَ عَمَلِكَ",
      'urduTranslation':
          "اللہ کے سپرد کرتا ہوں تیرا دین اور تیری امانت داری کی صفت اور تیرے عمل کا انجام۔",
      'color': '0xFFFF9800', // Orange
    },
    {
      'arabicText':
          "اَلْحَمْدُ لِلّٰهِ الَّذِيْ عَافَانِيْ مِمَّا ابْتَلَاكَ بِهِ وَفَضَّلَنِيْ عَلٰى كَثِيْرٍ مِّمَّنْ خَلَقَ تَفْضِيْلًا۔",
      'urduTranslation':
          "سب تعریفیں اللہ کے لئے ہیں جس نے مجھے اس حال سے بچایا جس میں تجھے مبتلا کیا، اور اس نے اپنی بہت سی مخلوق پر مجھے فضیلت دی۔",
      'color': '0xFF9C2320', // Purple
    },
    {
      'arabicText':
          "بِسْمِ اللّٰهِ اَللّٰهُمَّ اَذْهِبْ حَرَّهَا وَ بَرْدَهَا وَوَصَبَهَا",
      'urduTranslation':
          "میں اللہ کے نام سے دم کرتا ہوں، اے اللہ اس کی گرمی اور تکلیف دینے والی ٹھنڈک اور اس کے لاۓ ہوۓ مرض کو دُور فرما۔ اس کے بعد یوں کہے: قُمْ بِاِذْنِ اللّٰهِ ۔ اللہ کے حکم سے کھڑا ہو۔",
      'color': '0xFFFF9800', // Orange
    },
    {
      'arabicText': "اَللّٰهُمَّ بَارِكْ فِيْهِ وَلَا يَضُرُّهٗ",
      'urduTranslation': "اے اللہ! اس میں برکت عطا فرما اور ضرر سے اسے بچا",
      'color': '0xFF9C2440', // Purple
    },
    {
      'arabicText':
          "اَلْحَمْدُ لِلّٰهِ الَّذِيْ عَافَانِيْ مِمَّا ابْتَلَاكَ بِهِ وَفَضَّلَنِيْ عَلٰى كَثِيْرٍ مِّمَّنْ خَلَقَ تَفْضِيْلًا۔",
      'urduTranslation':
          "سب تعریفیں اللہ کے لئے ہیں جس نے مجھے اس حال سے بچایا جس میں تجھے مبتلا کیا، اور اس نے اپنی بہت سی مخلوق پر مجھے فضیلت دی۔",
      'color': '0xFFFF9800', // Orange
    },
  ];

  // Variable to track selected tab
  bool isPopularTabSelected = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber[200],
          elevation: 0,
          title: const Text(
            'Tasbeeh',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: Column(
          children: [
            // Top Image Section
            Container(
              width: double.infinity,
              height: 150,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/quraaaan.jpg'), // Replace with your image path
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isPopularTabSelected = true;
                      });
                    },
                    child: TabButton(
                      title: 'POPULAR TASBEEH',
                      isSelected: isPopularTabSelected,
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isPopularTabSelected = false;
                      });
                    },
                    child: TabButton(
                      title: 'MY TASBEEH',
                      isSelected: !isPopularTabSelected,
                    ),
                  ),
                ),
              ],
            ),

            // Inside the ListView.builder
            Expanded(
              child: ListView.builder(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                itemCount: tasbeehList.length,
                itemBuilder: (context, index) {
                  final tasbeeh = tasbeehList[index];
                  String hexColor = tasbeeh['color']?.replaceAll("0x", "") ??
                      "FF000000"; // Remove "0x"

                  return GestureDetector(
                    onTap: () {
                      // Ensure state is mounted before navigating
                      if (mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TasbeehScreen(
                              arabicText: tasbeeh['arabicText']!,
                              uniqueKey: 'tasbeeh_$index',
                            ),
                          ),
                        );
                      }
                    },
                    child: TasbeehCard(
                      title: 'Tasbeeh ${index + 1}',
                      arabicText: tasbeeh['arabicText']!,
                      urduTranslation: tasbeeh['urduTranslation']!,
                    ),
                  );
                },
              ),
            ),
          ],
        ),

        // Floating Action Button
        floatingActionButton: !isPopularTabSelected
            ? FloatingActionButton(
                onPressed: () {
                  if (mounted) {
                    print('Add new Tasbeeh');
                  }
                },
                backgroundColor: Colors.orange,
                child: const Icon(Icons.add),
              )
            : null,
      ),
    );
  }
}

class TabButton extends StatelessWidget {
  final String title;
  final bool isSelected;

  const TabButton({required this.title, required this.isSelected, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isSelected ? Colors.orange : Colors.transparent,
            width: 3,
          ),
        ),
      ),
      child: Center(
        child: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.black : Colors.grey,
          ),
        ),
      ),
    );
  }
}

class TasbeehCard extends StatelessWidget {
  final String title;
  final String arabicText;
  final String urduTranslation;

  const TasbeehCard({
    required this.title,
    required this.arabicText,
    required this.urduTranslation,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.green, // Green Card Background
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white, // White text for the title
                fontWeight: FontWeight.bold,
              ),
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 10),
            Text(
              arabicText,
              style: const TextStyle(
                fontSize: 18,
                color: Colors.black, // Arabic text in Black
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              textDirection: TextDirection.rtl,
            ),
            const SizedBox(height: 8),
            Text(
              urduTranslation,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white, // Urdu text in White
              ),
              textDirection: TextDirection.rtl,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class Subject extends StatefulWidget {
  const Subject({super.key});

  @override
  State<Subject> createState() => _SubjectState();
}

class _SubjectState extends State<Subject> {
  final List<String> urduSubjects = [
    "اجماع کا حجت ہونا",
    "اللہ کے سوا کوئی اور معبود نہیں",
    "امربالمعروف کا بیان",
    "اتباع محمد صلی اللہ علیہ وسلم ہی میں سب کچھ ہے",
    "اجارہ کا حکم",
    "احساناتِ الٰہی",
    "اللہ رسول اور اولی الامر کی اطاعت بشرطیکہ وہ اللہ اور رسول کے حکم کے مطابق فیصلہ کرے",
    "امہات المومنین اور ان کے خاص آداب",
    "اہل کتاب و مشرکین کا آپ کو صادق جاننا",
  ];

  final List<String> englishSubjects = [
    "Consensus as a Proof",
    "There is no God but Allah",
    "Commandment of Enjoining Good",
    "Following Muhammad (PBUH) is Everything",
    "Ruling on Leasing",
    "Divine Blessings",
    "Obeying Allah, the Messenger, and those in Authority",
    "Mothers of the Believers and Their Special Etiquettes",
    "Acknowledging Your Truthfulness",
    "Understanding the Divine",
    "Faith and Belief in Practice",
    "The Path of Guidance",
    "Keys to Wisdom",
    "Lessons from Prophetic Teachings",
    "Signs of True Leadership",
  ];

  // Variable to track the current language
  bool isUrdu = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFF333333),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFD4A5DD), // Top gradient color
                  Color(0xFF7C98EE), // Bottom gradient color
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: const Text(
            "Subjects",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: Colors.white),
              onPressed: () {
                // Implement search functionality here
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // Search Field
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFFD4A5DD), // Top gradient color
                    Color(0xFF7C98EE), // Bottom gradient color
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: TextField(
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor:
                      Colors.black, // Background color of the search field
                  hintText: "Search Subjects",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search,
                      color: Colors.white), // White icon
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.close,
                        color: Colors.white), // White icon
                    onPressed: () {
                      // Clear search functionality
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // Tabs for Urdu and English
            Container(
              color: const Color(0xFF222222),
              height: 48,
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isUrdu = true;
                        });
                      },
                      child: Center(
                        child: Text(
                          "Urdu",
                          style: TextStyle(
                            color: isUrdu ? Colors.white : Colors.grey,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const VerticalDivider(
                    color: Colors.white,
                    thickness: 1,
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          isUrdu = false;
                        });
                      },
                      child: Center(
                        child: Text(
                          "English",
                          style: TextStyle(
                            color: isUrdu ? Colors.grey : Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Subjects List
            Expanded(
              child: ListView.separated(
                physics:
                    const AlwaysScrollableScrollPhysics(), // Ensure scrolling is always enabled
                itemCount:
                    isUrdu ? urduSubjects.length : englishSubjects.length,
                separatorBuilder: (_, __) => const Divider(
                  color: Colors.grey,
                  height: 1,
                ),
                itemBuilder: (context, index) {
                  final subjects = isUrdu ? urduSubjects : englishSubjects;
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    tileColor: const Color(0xFF444444),
                    leading: isUrdu
                        ? const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.white,
                            size: 16,
                          )
                        : null,
                    trailing: isUrdu
                        ? null
                        : const Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white,
                            size: 16,
                          ),
                    title: Text(
                      subjects[index],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                      textAlign: isUrdu ? TextAlign.right : TextAlign.left,
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

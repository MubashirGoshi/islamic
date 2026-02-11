import 'package:flutter/material.dart';

class Recitations extends StatefulWidget {
  const Recitations({super.key});

  @override
  State<Recitations> createState() => _RecitationsState();
}

class _RecitationsState extends State<Recitations> {
  final List<Map<String, String>> surahs = [
    {'urdu': 'الفاتحة', 'english': 'Surat-ul-Fateha', 'verses': 'Verses 7'},
    {'urdu': 'البقرة', 'english': 'Surat-ul-Baqara', 'verses': 'Verses 286'},
    {
      'urdu': 'آل عمران',
      'english': 'Surat Aal-e-Imran',
      'verses': 'Verses 200'
    },
    {'urdu': 'النساء', 'english': 'Surat-un-Nissa', 'verses': 'Verses 176'},
    {'urdu': 'المائدة', 'english': 'Surat-ul-Maeeda', 'verses': 'Verses 120'},
    {'urdu': 'الأنعام', 'english': 'Surat-ul-Anam', 'verses': 'Verses 165'},
    {'urdu': 'الأعراف', 'english': 'Surat-ul-Araf', 'verses': 'Verses 206'},
    {'urdu': 'الأنفال', 'english': 'Surat-ul-Anfal', 'verses': 'Verses 75'},
    {'urdu': 'التوبة', 'english': 'Surat-ut-Tawba', 'verses': 'Verses 129'},
    {'urdu': 'يونس', 'english': 'Surat Yunus', 'verses': 'Verses 109'},
    {'urdu': 'هود', 'english': 'Surat Hud', 'verses': 'Verses 123'},
    {'urdu': 'يوسف', 'english': 'Surat Yusuf', 'verses': 'Verses 111'},
    {'urdu': 'الرعد', 'english': 'Surat Ar-Ra’d', 'verses': 'Verses 43'},
    {'urdu': 'ابراهيم', 'english': 'Surat Ibrahim', 'verses': 'Verses 52'},
    {'urdu': 'الحجر', 'english': 'Surat Al-Hijr', 'verses': 'Verses 99'},
  ];

  int selectedIndex = 0; // Default selected tab index
  List<Map<String, String>> favoriteSurahs = []; // List for favorite Surahs

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey[800],
        appBar: AppBar(
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  const Color.fromARGB(255, 203, 221, 236),
                  const Color.fromARGB(255, 0, 161, 83),
                  const Color.fromARGB(169, 0, 218, 7),
                ],
              ),
            ),
          ),
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: const Text(
            "Recitations",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: const Center(child: Icon(Icons.search)),
            ),
          ],
        ),
        body: Column(
          children: [
            // Header Section
            Container(
              width: double.infinity,
              height: 180,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/recited.png'), // Replace with your header image path
                  fit: BoxFit.contain,
                ),
              ),
            ),
            // Tab Section
            Container(
              color: const Color(0xFF333333),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TabButton(
                    title: "BY SURAH",
                    isSelected: selectedIndex == 0,
                    onPressed: () => setState(() => selectedIndex = 0),
                  ),
                  TabButton(
                    title: "BY PARAH",
                    isSelected: selectedIndex == 1,
                    onPressed: () => setState(() => selectedIndex = 1),
                  ),
                  TabButton(
                    title: "FAVOURITE",
                    isSelected: selectedIndex == 2,
                    onPressed: () => setState(() => selectedIndex = 2),
                  ),
                ],
              ),
            ),
            // Content based on selected tab
            Expanded(
              child: selectedIndex == 0
                  ? ListView.builder(
                      itemCount: surahs.length,
                      itemBuilder: (context, index) {
                        final surah = surahs[index];
                        return SurahTile(
                          urdu: surah['urdu']!,
                          english: surah['english']!,
                          verses: surah['verses']!,
                          onHeartPressed: () {
                            setState(() {
                              if (!favoriteSurahs.contains(surah)) {
                                favoriteSurahs.add(surah);
                              }
                            });
                          },
                        );
                      },
                    )
                  : selectedIndex == 2
                      ? (favoriteSurahs.isNotEmpty
                          ? ListView.builder(
                              itemCount: favoriteSurahs.length,
                              itemBuilder: (context, index) {
                                final surah = favoriteSurahs[index];
                                return SurahTile(
                                  urdu: surah['urdu']!,
                                  english: surah['english']!,
                                  verses: surah['verses']!,
                                  onHeartPressed: () {
                                    setState(() {
                                      favoriteSurahs.remove(surah);
                                    });
                                  },
                                );
                              },
                            )
                          : const Center(
                              child: Text(
                                "No Favorites Added",
                                style: TextStyle(color: Colors.white),
                              ),
                            ))
                      : const Center(
                          child: Text(
                            "Coming Soon...",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }
}

class TabButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onPressed;

  const TabButton({
    required this.title,
    required this.isSelected,
    required this.onPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.orange : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class SurahTile extends StatelessWidget {
  final String urdu;
  final String english;
  final String verses;
  final VoidCallback onHeartPressed;

  const SurahTile({
    required this.urdu,
    required this.english,
    required this.verses,
    required this.onHeartPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFF333333),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Stack(
        children: [
          // Four corner images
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
            bottom: 5,
            left: 5,
            child: Image.asset(
              'assets/bleft.png',
              width: 28,
              height: 28,
              color: Colors.green,
            ),
          ),
          Positioned(
            bottom: 5,
            right: 5,
            child: Image.asset(
              'assets/bright.png',
              width: 28,
              height: 28,
              color: Colors.green,
            ),
          ),
          // Main ListTile content
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              leading: Text(
                urdu,
                style: const TextStyle(
                  color: Colors.green,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.right,
              ),
              title: Text(
                english,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                verses,
                style: const TextStyle(color: Colors.grey),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.favorite_border, color: Colors.red),
                onPressed: onHeartPressed,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

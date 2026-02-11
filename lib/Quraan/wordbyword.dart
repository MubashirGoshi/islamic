import 'package:flutter/material.dart';

class WordByWord extends StatefulWidget {
  const WordByWord({Key? key}) : super(key: key);

  @override
  State<WordByWord> createState() => _WordByWordState();
}

class _WordByWordState extends State<WordByWord>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.arrow_back, color: Colors.black),
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            "Word By Word Quran",
            style: TextStyle(
                color: Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.search, color: Colors.black),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
        extendBodyBehindAppBar: true,
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF5CBA7), Color(0xFFD6DBDF)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 100),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 20,
                runSpacing: 10,
                children: _buildCircularUrduLetters(),
              ),
              const SizedBox(height: 30),
              TabBar(
                controller: _tabController,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.black,
                tabs: const [
                  Tab(text: "BY SURAH"),
                  Tab(text: "BY PARAH"),
                  Tab(text: "FAVOURITE"),
                ],
              ),
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildSurahList(),
                    _buildParahList(),
                    _buildFavoriteList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildCircularUrduLetters() {
    final urduLetters = ["ا", "ب", "پ", "ت", "ث", "ج"];
    return urduLetters
        .map(
          (letter) => Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(color: Colors.black, width: 1),
            ),
            alignment: Alignment.center,
            child: Text(
              letter,
              textDirection: TextDirection.ltr, // Ensures proper direction
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
          ),
        )
        .toList();
  }

  Widget _buildSurahList() {
    final surahList = [
      {"name": "Surat-ul-Fateha", "verses": "7"},
      {"name": "Surat-ul-Baqara", "verses": "286"},
      {"name": "Surat Aal-e-Imran", "verses": "200"},
      {"name": "Surat-un-Nissa", "verses": "176"},
      {"name": "Surat-ul-Maeeda", "verses": "120"},
      {"name": "Surat-ul-Anaam", "verses": "165"},
      {"name": "Surat-ul-Araf", "verses": "206"},
      {"name": "Surat-ul-Anfal", "verses": "75"},
      {"name": "Surat-ul-Tawba", "verses": "129"},
      {"name": "Surat-Yunus", "verses": "109"},
      {"name": "Surat-Hud", "verses": "123"},
      {"name": "Surat-Yusuf", "verses": "111"},
      {"name": "Surat-ar-Raad", "verses": "43"},
      {"name": "Surat-Ibrahim", "verses": "52"},
      {"name": "Surat-Al-Hijr", "verses": "99"},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: surahList.length,
      itemBuilder: (context, index) {
        final surah = surahList[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          color: Colors.grey[800],
          child: Stack(
            children: [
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
              ListTile(
                leading: Text(
                  "${index + 1}",
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
                title: Text(
                  surah["name"]!,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.green),
                ),
                subtitle: Text(
                  "Verses ${surah["verses"]}",
                  style: const TextStyle(color: Colors.white70),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.favorite_border, color: Colors.red),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildParahList() {
    final parahList = [
      {"name": "Parah 1", "start": "Surat-ul-Fateha", "end": "Surat-ul-Baqara"},
      {"name": "Parah 2", "start": "Surat-ul-Baqara", "end": "Surat-ul-Baqara"},
      {"name": "Parah 3", "start": "Surat-ul-Baqara", "end": "Surat-ul-Baqara"},
      {"name": "Parah 4", "start": "Surat-ul-Baqara", "end": "Surat-ul-Baqara"},
      {"name": "Parah 5", "start": "Surat-ul-Baqara", "end": "Surat-ul-Baqara"},
      {"name": "Parah 6", "start": "Surat-ul-Baqara", "end": "Surat-ul-Baqara"},
      {"name": "Parah 7", "start": "Surat-ul-Baqara", "end": "Surat-ul-Baqara"},
      {"name": "Parah 8", "start": "Surat-ul-Baqara", "end": "Surat-ul-Baqara"},
      {"name": "Parah 9", "start": "Surat-ul-Baqara", "end": "Surat-ul-Baqara"},
      {
        "name": "Parah 10",
        "start": "Surat-ul-Baqara",
        "end": "Surat-ul-Baqara"
      },
      {
        "name": "Parah 11",
        "start": "Surat-ul-Baqara",
        "end": "Surat-ul-Baqara"
      },

      {
        "name": "Parah 3",
        "start": "Surat-ul-Baqara",
        "end": "Surat Aal-e-Imran"
      },
      // Add more entries as needed
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: parahList.length,
      itemBuilder: (context, index) {
        final parah = parahList[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          color: Colors.grey[700],
          child: Stack(
            children: [
              Positioned(
                top: 5,
                left: 5,
                child: Image.asset(
                  'assets/tleft.png',
                  width: 28,
                  height: 28,
                  color: Colors.white,
                ),
              ),
              Positioned(
                top: 5,
                right: 5,
                child: Image.asset(
                  'assets/tright.png',
                  width: 28,
                  height: 28,
                  color: Colors.white,
                ),
              ),
              Positioned(
                bottom: 5,
                left: 5,
                child: Image.asset(
                  'assets/bleft.png',
                  width: 28,
                  height: 28,
                  color: Colors.white,
                ),
              ),
              Positioned(
                bottom: 5,
                right: 5,
                child: Image.asset(
                  'assets/bright.png',
                  width: 28,
                  height: 28,
                  color: Colors.white,
                ),
              ),
              ListTile(
                leading: Text(
                  "${index + 1}",
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
                title: Text(
                  parah["name"]!,
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue),
                ),
                subtitle: Text(
                  "Start: ${parah["start"]} - End: ${parah["end"]}",
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFavoriteList() {
    final favoriteList = [
      {"name": "Surat-ul-Fateha", "verses": "7"},
      {"name": "Surat-ul-Fateha", "verses": "7"},
      {"name": "Surat-ul-Fateha", "verses": "7"},
      {"name": "Surat-ul-Fateha", "verses": "7"},
      {"name": "Surat-ul-Fateha", "verses": "7"},
      {"name": "Surat-ul-Fateha", "verses": "7"},

      {"name": "Surat-Yusuf", "verses": "111"},
      {"name": "Surat-Yusuf", "verses": "111"},
      {"name": "Surat-Yusuf", "verses": "111"},
      {"name": "Surat-Yusuf", "verses": "111"},
      {"name": "Surat-Yusuf", "verses": "111"},
      {"name": "Surat-Yusuf", "verses": "111"},

      // Add more entries based on user preferences
    ];

    return favoriteList.isEmpty
        ? const Center(
            child: Text(
              "No Favorites Added",
              style: TextStyle(color: Colors.black54, fontSize: 16),
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: favoriteList.length,
            itemBuilder: (context, index) {
              final surah = favoriteList[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 5),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                color: Colors.grey[600],
                child: Stack(
                  children: [
                    Positioned(
                      top: 5,
                      left: 5,
                      child: Image.asset('assets/tleft.png',
                          width: 28, height: 28, color: Colors.orange),
                    ),
                    Positioned(
                      top: 5,
                      right: 5,
                      child: Image.asset('assets/tright.png',
                          width: 28, height: 28, color: Colors.orange),
                    ),
                    Positioned(
                      bottom: 5,
                      left: 5,
                      child: Image.asset('assets/bleft.png',
                          width: 28, height: 28, color: Colors.orange),
                    ),
                    Positioned(
                      bottom: 5,
                      right: 5,
                      child: Image.asset('assets/bright.png',
                          width: 28, height: 28, color: Colors.orange),
                    ),
                    ListTile(
                      leading: Text(
                        "${index + 1}",
                        style:
                            const TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      title: Text(
                        surah["name"]!,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange),
                      ),
                      subtitle: Text(
                        "Verses ${surah["verses"]}",
                        style: const TextStyle(color: Colors.white70),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          // Logic to remove from favorites
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
  }
}

import 'package:flutter/material.dart';

class Supplication extends StatefulWidget {
  const Supplication({super.key});

  @override
  State<Supplication> createState() => _SupplicationState();
}

class _SupplicationState extends State<Supplication>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> supplications = [
    {
      "count": 14,
      "title": "حمد و ثناء اور توبہ و استغفار",
      "number": "01",
      "color": Colors.green.shade100,
      "image": "assets/sua.png",
    },
    {
      "count": 6,
      "title": "توبہ و استغفار",
      "number": "02",
      "color": Colors.red.shade100,
      "image": "assets/dua1.png",
    },
    {
      "count": 13,
      "title": "سوتے وقت کی دعائیں",
      "number": "03",
      "color": Colors.blue.shade100,
      "image": "assets/dua2.png",
    },
    {
      "count": 1,
      "title": "رات کو کروٹ بدلتے وقت کی دعا",
      "number": "04",
      "color": Colors.purple.shade100,
      "image": "assets/dua3.png",
    },
    {
      "count": 1,
      "title": "نیند میں گھبراہٹ یا وحشت کے وقت کی دعا",
      "number": "05",
      "color": Colors.green.shade200,
      "image": "assets/dua5.jpeg",
    },
    {
      "count": 1,
      "title": "نیند سے بیدار ہونے کی دعائیں",
      "number": "03",
      "color": const Color.fromARGB(255, 111, 189, 113),
      "image": "assets/dua1.png",
    },
    {
      "count": 1,
      "title": "بیت الخلا میں داخل ہونے کی دعا",
      "number": "01",
      "color": const Color.fromARGB(255, 111, 189, 113),
      "image": "assets/dua3.png",
    },
    {
      "count": 1,
      "title": "بیت الخلاء سے نکلنے کی دعا",
      "number": "01",
      "color": const Color.fromARGB(255, 44, 175, 207),
      "image": "assets/dua2.png",
    },
    {
      "count": 1,
      "title": "مسجد کی طرف جانے کی دعا",
      "number": "01",
      "color": const Color.fromARGB(255, 44, 175, 207),
      "image": "assets/dua5.jpeg",
    },
    {
      "count": 1,
      "title": "مسجد میں داخل ہونے کی دعا",
      "number": "01",
      "color": const Color.fromARGB(255, 101, 129, 136),
      "image": "assets/dua1.png",
    },
    {
      "count": 1,
      "title": "مسجد سے نکلنے کی دعا",
      "number": "01",
      "color": const Color.fromARGB(255, 101, 129, 136),
      "image": "assets/dua2.png",
    },
    {
      "count": 1,
      "title": "وضو سے پہلے کی دوا",
      "number": "01",
      "color": const Color.fromARGB(255, 86, 153, 170),
      "image": "assets/dua2.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120), // Adjust the height if necessary
        child: AppBar(
          title: const Text("Supplication"),
          centerTitle: true,
          backgroundColor:
              Colors.transparent, // Make the background transparent
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blue,
                  Colors.purple
                ], // Set your gradient colors
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          bottom: TabBar(
            controller: _tabController,
            indicatorColor: Colors.purple,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey,
            tabs: const [
              Tab(text: "URDU"),
              Tab(text: "ENGLISH"),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildSupplicationsList(),
          Center(
            child: Text(
              "English Translation Coming Soon",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSupplicationsList() {
    return ListView.builder(
      padding: const EdgeInsets.all(8.0),
      itemCount: supplications.length,
      itemBuilder: (context, index) {
        final supplication = supplications[index];
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Container(
            height: 120,
            decoration: BoxDecoration(
              color: supplication["color"],
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                // Image Section
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.asset(
                      supplication["image"],
                      fit: BoxFit.contain,
                      height: 120,
                      width: 90,
                    ),
                  ),
                ),
                // Text Section
                Expanded(
                  flex: 5,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 16.0, horizontal: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          "${supplication["count"]} دعائیں",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          supplication["title"],
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[800],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Number Section
                Container(
                  width: 50,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: const BorderRadius.only(
                      topRight: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    supplication["number"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

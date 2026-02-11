import 'package:flutter/material.dart';

class UnderstandQuran extends StatefulWidget {
  const UnderstandQuran({Key? key}) : super(key: key);

  @override
  State<UnderstandQuran> createState() => _UnderstandQuranState();
}

class _UnderstandQuranState extends State<UnderstandQuran> {
  // Tracks the expanded state of each ListTile
  List<bool> isExpanded = List<bool>.filled(15, false);

  @override
  Widget build(BuildContext context) {
    // MediaQuery for responsiveness
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.grey[800],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Top image section
          Container(
            height: screenHeight * 0.25, // 25% of screen height
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/quraanunderstan.png'),
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Title section
          Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
            child: Container(
              color: Colors.white,
              height: screenHeight * 0.07, // 7% of screen height
              width: double.infinity,
              child: const Padding(
                padding: EdgeInsets.only(left: 20),
                child: Text(
                  "Lessons",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // List section
          Expanded(
            child: ListView.builder(
              itemCount: 15,
              itemBuilder: (context, index) {
                // List with 15 unique lessons
                final lessons = [
                  "سبق 1a",
                  "سبق 1b",
                  "ٹیسٹ 1",
                  "سبق 2a",
                  "سبق 2b",
                  "ٹیسٹ 2",
                  "سبق 3a",
                  "سبق 3b",
                  "ٹیسٹ 3",
                  "سبق 4a",
                  "سبق 4b",
                  "ٹیسٹ 4",
                  "سبق 5a",
                  "سبق 5b",
                  "ٹیسٹ 5",
                ];

                return Column(
                  children: [
                    // Main ListTile
                    Card(
                      margin: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.05,
                        vertical: screenHeight * 0.005,
                      ),
                      child: ListTile(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.04,
                        ),
                        leading: IconButton(
                          icon: Icon(
                            isExpanded[index]
                                ? Icons.arrow_drop_up
                                : Icons.arrow_drop_down,
                            color: Colors.black,
                          ),
                          onPressed: () {
                            setState(() {
                              isExpanded[index] = !isExpanded[index];
                            });
                          },
                        ),
                        title: Text(
                          lessons[index],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.right,
                          textDirection: TextDirection.rtl,
                        ),
                        tileColor: Colors.green,
                      ),
                    ),
                    // Nested ListTile
                    if (isExpanded[index])
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.05,
                          vertical: screenHeight * 0.005,
                        ),
                        child: Container(
                          padding: EdgeInsets.all(screenWidth * 0.03),
                          color: Colors.grey[850],
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.end, // Align to the right
                            children: [
                              Text(
                                lessons[index],
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                                textAlign: TextAlign.right,
                                textDirection: TextDirection.rtl,
                              ),
                              SizedBox(width: screenWidth * 0.1),
                              const Icon(Icons.menu_book, color: Colors.white),
                            ],
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class FahmulQuraan extends StatefulWidget {
  const FahmulQuraan({super.key});

  @override
  State<FahmulQuraan> createState() => _FahmulQuraanState();
}

class _FahmulQuraanState extends State<FahmulQuraan> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.black,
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
            "Fahm Ul Quran",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: const Center(
                child: Text(
                  "TAKE TEST",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Image and Title
            Container(
              width: double.infinity,
              height: 200, // Adjust height as needed
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                      'assets/fahm ul.jpg'), // Replace with your image path
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Last Seen Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Last seen',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            LessonCard(
              title: 'Lesson 1',
              subtitle: 'Beginner',
              onTap: () {},
            ),
            // Lessons Section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Lessons',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                children: [
                  // Beginner Lessons
                  for (int i = 1; i <= 10; i++)
                    LessonCard(
                      title: 'Lesson $i',
                      subtitle: 'Beginner',
                      onTap: () {},
                    ),
                  // Intermediate Lessons
                  for (int i = 11; i <= 20; i++)
                    LessonCard(
                      title: 'Lesson $i',
                      subtitle: 'Intermediate',
                      onTap: () {},
                    ),
                  // Advanced Lessons
                  for (int i = 21; i <= 30; i++)
                    LessonCard(
                      title: 'Lesson $i',
                      subtitle: 'Advanced',
                      onTap: () {},
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LessonCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const LessonCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        color: const Color(0xFF2C2C2C),
        margin: const EdgeInsets.symmetric(vertical: 8.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: ListTile(
          leading: const Icon(Icons.menu_book, color: Colors.white),
          title: Text(
            title,
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            subtitle,
            style: const TextStyle(color: Colors.grey),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, color: Colors.white),
        ),
      ),
    );
  }
}

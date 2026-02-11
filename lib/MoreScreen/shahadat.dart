import 'package:flutter/material.dart';

class Shahadat extends StatefulWidget {
  const Shahadat({super.key});

  @override
  State<Shahadat> createState() => _ShahadatState();
}

class _ShahadatState extends State<Shahadat> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.amber[200],
          elevation: 0,
          title: const Text(
            'Shahdat',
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
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFDCB9E), Color(0xFFFFF5EE)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(38.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 80),
                Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(38),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: const [
                          Text(
                            'أَشْهَدُ أَنْ لاَ إِلٰهَ إِلاَّ اللهُ وَحْدَهُ لاَ شَرِيكَ لَهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ',
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                            textDirection: TextDirection.rtl,
                          ),
                          SizedBox(height: 26),
                          Text(
                            'Ash-hadu Al-laaa Ilaaha Illa-llaahu Wahdahoo\nLaa Shareeka Lahoo Wa-Ash-hadu Anna\nMuhammadan Abduhoo Wa Rasooluhu',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 5,
                      left: 5,
                      child: Image.asset(
                        'assets/tleft.png',
                        width: 30,
                        height: 30,
                        color: Colors.green,
                      ),
                    ),
                    Positioned(
                      top: 5,
                      right: 5,
                      child: Image.asset(
                        'assets/tright.png',
                        width: 30,
                        height: 30,
                        color: const Color.fromARGB(255, 0, 231, 8),
                      ),
                    ),
                    Positioned(
                      bottom: 5,
                      left: 5,
                      child: Image.asset(
                        'assets/bleft.png',
                        width: 30,
                        height: 30,
                        color: Colors.green,
                      ),
                    ),
                    Positioned(
                      bottom: 5,
                      right: 5,
                      child: Image.asset(
                        'assets/bright.png',
                        width: 30,
                        height: 30,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(38),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: const [
                          Text(
                            'I bear witness!',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 16),
                          Text(
                            'That no-one is worthy of worship but Allah, the\nOne alone, without partner, and I bear witness\nThat Muhammad is His servant and Messenger.',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 5,
                      left: 5,
                      child: Image.asset(
                        'assets/tleft.png',
                        width: 30,
                        height: 30,
                        color: Colors.green,
                      ),
                    ),
                    Positioned(
                      top: 5,
                      right: 5,
                      child: Image.asset(
                        'assets/tright.png',
                        width: 30,
                        height: 30,
                        color: const Color.fromARGB(255, 0, 231, 8),
                      ),
                    ),
                    Positioned(
                      bottom: 5,
                      left: 5,
                      child: Image.asset(
                        'assets/bleft.png',
                        width: 30,
                        height: 30,
                        color: Colors.green,
                      ),
                    ),
                    Positioned(
                      bottom: 5,
                      right: 5,
                      child: Image.asset(
                        'assets/bright.png',
                        width: 30,
                        height: 30,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

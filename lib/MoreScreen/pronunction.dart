import 'package:flutter/material.dart';

class Pronunciation extends StatefulWidget {
  const Pronunciation({super.key});

  @override
  State<Pronunciation> createState() => _PronunciationState();
}

class _PronunciationState extends State<Pronunciation> {
  // Sample data to replicate the content from the image
  final List<Map<String, dynamic>> data = [
    {
      "title": "1 شفا",
      "details": [
        {"letter": "الف", "text": "سامنے والے اوپر نیچے کے چار دانت۔"},
        {"letter": "ب", "text": "سامنے اوپر والے دو دانت۔"},
        {"letter": "مثلی", "text": "سامنے نیچے والے دو دانت۔"}
      ],
    },
    {
      "title": "2 رباعی",
      "details": [
        {"text": "رباعی کے دائیں بائیں اوپر نیچے چار دانت۔"},
      ],
    },
    {
      "title": "3 انیاب",
      "details": [
        {"text": "انیاب کے دائیں بائیں اوپر نیچے نوک دار چار دانت۔"},
      ],
    },
    {
      "title": "4 ضواحک",
      "details": [
        {"text": "ضواحک کے دائیں بائیں اوپر نیچے چار دانت۔"},
      ],
    },
    {
      "title": "5 خواجر",
      "details": [
        {
          "text":
              "خواجر کے دائیں بائیں اوپر نیچے بارہ دانت یعنی ہر جانب تین تین دانت۔"
        },
      ],
    },
    {
      "title": "6 نواجز",
      "details": [
        {"text": "نواجز کے کے دائیں بائیں اوپر نیچے اخری چارداڑیں۔"},
      ],
    },
    {
      "title": "7 از راس",
      "details": [
        {"text": " از راس تمام داڑھوں کا مجموعہ جس کی وحد زرس ہے۔"},
      ],
    },
    {
      "title": "8 جوف دہ",
      "details": [
        {"text": "جوف دہن منہ کے اندر کا خلا۔"},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'خارج الحروف',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.orange.shade300,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: data.length, // Display 6 cards (double the original count)
          itemBuilder: (context, index) {
            final item =
                data[index % data.length]; // Loop back to the data list
            return Card(
              margin: const EdgeInsets.only(bottom: 12.0),
              color: Colors.grey.shade800,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      item["title"],
                      textDirection:
                          TextDirection.rtl, // Right-to-left alignment
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...item["details"].map<Widget>((detail) {
                      final letter = detail["letter"] ?? '';
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Text.rich(
                          TextSpan(
                            children: [
                              if (letter.isNotEmpty)
                                TextSpan(
                                  text: "$letter: ",
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                              TextSpan(
                                text: detail["text"],
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          textDirection:
                              TextDirection.rtl, // Right-to-left alignment
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

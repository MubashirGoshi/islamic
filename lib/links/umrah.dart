import 'package:flutter/material.dart';



class UmrahGuideScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("عمرہ گائیڈ"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "عمرہ کرنے کا مکمل طریقہ",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.green),
                ),
                SizedBox(height: 10),
                Text(
                  "1. نیت کریں کہ آپ اللہ کی رضا کے لیے عمرہ کر رہے ہیں۔\n"
                  "2. احرام باندھیں اور تلبیہ پڑھیں۔\n"
                  "3. مکہ مکرمہ پہنچ کر مسجد الحرام میں داخل ہوں۔\n"
                  "4. طواف کریں (کعبہ کے گرد سات چکر لگائیں)۔\n"
                  "5. مقامِ ابراہیم پر دو رکعت نماز پڑھیں۔\n"
                  "6. صفا اور مروہ کے درمیان سعی کریں۔\n"
                  "7. مرد حلق (سر منڈوانا) اور عورت قصر (بال کاٹنا) کریں۔\n"
                  "8. احرام کھول کر عام لباس پہن لیں۔\n"
                  "9. مدینہ منورہ جانا (اختیاری)۔",
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

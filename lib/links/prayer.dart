import 'package:flutter/material.dart';

class Prayerscreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("نماز کا طریقہ"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.3),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "نماز کا طریقہ",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 10),
                Text(
                  "1. نیت کرنا:\nنماز شروع کرنے سے پہلے دل میں نیت کرنا ضروری ہے کہ آپ کس نماز کو پڑھنے جا رہے ہیں۔",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "2. تکبیر تحریمہ:\nنماز شروع کرنے کے لیے آپ ہاتھوں کو کانوں تک اٹھا کر کہتے ہیں: 'اللہ اکبر'",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "3. قیام:\nقیام میں آپ سورہ فاتحہ اور کوئی دوسری سورہ پڑھتے ہیں۔",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "4. رکوع:\nرکوع میں 'سُبْحَانَ رَبِّیَ الْعَظِیْمِ' پڑھتے ہیں۔",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "5. سجدہ:\nسجدہ میں 'سُبْحَانَ رَبِّیَ الْأَعْلَیٰ' پڑھتے ہیں۔",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "6. جلسہ:\nپہلے سجدے کے بعد بیٹھ کر دعا پڑھتے ہیں۔",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "7. دوسرا سجدہ:\nدوسرا سجدہ کرنے کے بعد دوبارہ قیام میں آتے ہیں۔",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "8. تشہد:\nنماز کے آخری حصے میں تشہد پڑھا جاتا ہے۔",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "9. سلام پھیرنا:\nنماز کے آخر میں دائیں اور بائیں طرف 'السلام علیکم ورحمة اللہ' کہا جاتا ہے۔",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                SizedBox(height: 8),
                Text(
                  "10. نماز کی اقسام:\nفرض، سنت، اور نفل نمازیں شامل ہیں۔",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

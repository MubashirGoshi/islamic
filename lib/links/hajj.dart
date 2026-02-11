import 'package:flutter/material.dart';

class HajjGuideScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("حج کی مکمل رہنمائی"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.brown.shade100,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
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
                Center(
                  child: Text(
                    "حج کی مکمل رہنمائی",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.brown.shade900,
                    ),
                  ),
                ),
                SizedBox(height: 10),
                buildSection("📌 حج کی اہمیت", "حج اسلام کے پانچ ستونوں میں سے ایک ہے، جو ہر صاحب استطاعت مسلمان پر زندگی میں ایک بار فرض ہے۔ یہ روحانی پاکیزگی اور گناہوں کی معافی کا ذریعہ ہے۔"),
                buildSection("🕋 حج کی اقسام", "حج تمتع: پہلے عمرہ پھر حج\nحج قِران: عمرہ اور حج ایک ساتھ\nحج فرد: صرف حج"),
                buildSection("🕌 حج کے ارکان", "1. احرام باندھنا\n2. یوم الترویہ (منی جانا)\n3. عرفہ میں وقوف\n4. مزدلفہ میں رات گزارنا\n5. رمی جمار (کنکریاں پھینکنا)\n6. قربانی کرنا\n7. طواف افاضہ\n8. حلق یا قصر\n9. طواف وداع"),
                buildSection("🛫 حج کی تیاری", "ویزا، مالی اور جسمانی تیاری ضروری ہے۔ حج کے دنوں میں سخت جسمانی مشقت ہوتی ہے۔"),
                buildSection("📅 حج کے ایام", "8 ذوالحجہ: منی جانا\n9 ذوالحجہ: عرفات میں وقوف\n10 ذوالحجہ: قربانی، کنکریاں مارنا، حلق\n11-13 ذوالحجہ: کنکریاں مارنا اور منی میں قیام"),
                buildSection("🌟 حج کے فوائد", "حج سے گناہ معاف ہوتے ہیں، روحانیت میں اضافہ ہوتا ہے اور اللہ سے قربت نصیب ہوتی ہے۔"),
                buildSection("🛑 حج کے آداب", "صبر، سکون، اخلاقی رویہ، ذکر و دعا، حج کو اللہ کے لیے خالص نیت سے ادا کرنا۔"),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildSection(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.brown.shade800,
          ),
        ),
        SizedBox(height: 5),
        Text(
          content,
          style: TextStyle(fontSize: 16, color: Colors.black87),
        ),
      ],
    );
  }
}

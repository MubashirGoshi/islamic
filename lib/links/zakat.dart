import 'package:flutter/material.dart';
class ZakatScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("زکات کی اہمیت"),
        centerTitle: true,
        backgroundColor: Colors.green[700],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 3,
                  blurRadius: 7,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "1. فرضیت",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green[800]),
                ),
                SizedBox(height: 8),
                Text(
                  "زکات قرآن و سنت سے ثابت ہے اور یہ ہر صاحبِ نصاب مسلمان پر فرض ہے۔ قرآن میں اللہ تعالیٰ نے فرمایا:\n\n"
                  "اور جو لوگ اپنے مالوں میں سے زکات دیتے ہیں، وہی کامیاب ہیں۔ (سورہ التوبہ 9:103)\n\n"
                  "اس کے علاوہ نبی صلی اللہ علیہ وسلم نے بھی زکات کی اہمیت اور فرضیت کو واضح کیا ہے۔",
                  textAlign: TextAlign.justify,
                  style: TextStyle(fontSize: 16),
                ),
                Divider(thickness: 1.5),
                
                Text(
                  "2. زکات دینے کا مقصد",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green[800]),
                ),
                SizedBox(height: 8),
                Text(
                  "✔ معاشرتی انصاف: زکات غریبوں کو مالی امداد فراہم کرتی ہے۔\n"
                  "✔ دولت کی پاکیزگی: زکات دینے سے دولت پاک اور برکت والی ہوتی ہے۔\n"
                  "✔ روحانی فوائد: زکات انسان کو تکبر اور خودغرضی سے بچاتی ہے۔",
                  style: TextStyle(fontSize: 16),
                ),
                Divider(thickness: 1.5),

                Text(
                  "3. زکات کی مقدار اور حساب",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green[800]),
                ),
                SizedBox(height: 8),
                Text(
                  "زکات کی مقدار 2.5% ہے۔ اگر آپ کے پاس 100,000 روپے ہیں تو زکات 2,500 روپے ہوگی۔\n"
                  "مثال:\n"
                  "📌 نقد رقم: 100,000 روپے\n"
                  "📌 سونا: 100,000 روپے\n"
                  "📌 تجارتی مال: 50,000 روپے\n"
                  "کل زکات: 250,000 کا 2.5% یعنی 6,250 روپے۔",
                  style: TextStyle(fontSize: 16),
                ),
                Divider(thickness: 1.5),

                Text(
                  "4. زکات کے مستحق افراد",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green[800]),
                ),
                SizedBox(height: 8),
                Text(
                  "✔ غریب\n✔ یتیم\n✔ بیواہ\n✔ مسافر\n✔ قرضدار\n✔ اللہ کی راہ میں خرچ کرنے والے\n✔ غیر مسلم (اگر انہیں اسلام کے حق میں لانے کا امکان ہو)",
                  style: TextStyle(fontSize: 16),
                ),

                SizedBox(height: 16),
                Center(
                  child: ElevatedButton(
                    onPressed: () {},
                    child: Text("مزید معلومات"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green[700],
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      textStyle: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

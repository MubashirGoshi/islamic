import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';
import 'package:islam/links/hajj.dart';
import 'package:islam/links/prayer.dart';
import 'package:islam/links/umrah.dart';
import 'package:islam/links/zakat.dart';
import 'package:screenshot/screenshot.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class IbaadaatApp extends StatefulWidget {
  const IbaadaatApp({super.key});

  @override
  State<IbaadaatApp> createState() => _IbaadaatAppState();
}

class _IbaadaatAppState extends State<IbaadaatApp> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  ScreenshotController screenshotController =
      ScreenshotController(); // Screenshot controller
  Future<void> _shareScreen() async {
    try {
    await Share.share("https://play.google.com/store/apps/details?id=com.example.islam");
  } catch (e) {
    print("Error sharing text: $e");
  }
  }

  final List<Map<String, String>> items = [
    {"image": "assets/torch.png", "text": "Flashes"},
    {"image": "assets/dua.png", "text": "Consumplication"},
    {"image": "assets/islam.png", "text": "Shahadat"},
    {"image": "assets/tasbih.png", "text": "Tasbeeh"},
  ];
  Map<String, String> prayerTimes = {
    "Fajr": "05:00",
    "Dhuhr": "12:30",
    "Asr": "15:45",
    "Maghrib": "18:10",
    "Isha": "19:45",
  };

  String sunshine = "03:45";
  String sunrise = "03:50";
  String nowPrayer = "Fajr";
  String upcomingPrayer = "Dhuhr";
  String upcomingTime = "12:30";
  String currentDay = "";
  String currentTime = "";
  String currentIslamicDate = "";

  @override
  void initState() {
    super.initState();
    updateTime();
    Timer.periodic(Duration(seconds: 60), (timer) {
      updateTime();
    });
  }

  void updateTime() {
    final now = DateTime.now();
    currentDay = DateFormat("EEE: dd-MM-yyyy").format(now);
    currentTime = DateFormat('hh:mm a').format(now);
    var hijri = HijriCalendar.now();
    currentIslamicDate = "${hijri.hDay} ${hijri.longMonthName} ${hijri.hYear}";

    nowPrayer = getCurrentPrayer(now);
    upcomingPrayer = getUpcomingPrayer(now);

    // Convert upcoming prayer time to 12-hour format with AM/PM
    String rawTime = prayerTimes[upcomingPrayer] ?? "--:--";
    upcomingTime = _formatTo12Hour(rawTime);
   if(mounted){setState(() {});}
    
  }

  String getCurrentPrayer(DateTime now) {
    TimeOfDay nowTime = TimeOfDay(hour: now.hour, minute: now.minute);
    String currentPrayer = "Fajr";

    List<MapEntry<String, String>> allTimes = [
      MapEntry("Fajr", prayerTimes["Fajr"]!),
      MapEntry("Sunrise", sunrise),
      MapEntry("Sunshine", sunshine),
      MapEntry("Dhuhr", prayerTimes["Dhuhr"]!),
      MapEntry("Asr", prayerTimes["Asr"]!),
      MapEntry("Maghrib", prayerTimes["Maghrib"]!),
      MapEntry("Isha", prayerTimes["Isha"]!)
    ];

    for (int i = 0; i < allTimes.length; i++) {
      TimeOfDay prayerTime = _parseTime(allTimes[i].value);
      if (_isTimeBeforeOrEqual(prayerTime, nowTime)) {
        currentPrayer = allTimes[i].key;
      }
    }
    return currentPrayer;
  }

  String getUpcomingPrayer(DateTime now) {
    TimeOfDay nowTime = TimeOfDay(hour: now.hour, minute: now.minute);
    List<MapEntry<String, String>> allTimes = [
      MapEntry("Fajr", prayerTimes["Fajr"]!),
      MapEntry("Sunrise", sunrise),
      MapEntry("Sunshine", sunshine),
      MapEntry("Dhuhr", prayerTimes["Dhuhr"]!),
      MapEntry("Asr", prayerTimes["Asr"]!),
      MapEntry("Maghrib", prayerTimes["Maghrib"]!),
      MapEntry("Isha", prayerTimes["Isha"]!)
    ];

    for (var entry in allTimes) {
      TimeOfDay prayerTime = _parseTime(entry.value);
      if (_isTimeAfter(prayerTime, nowTime)) {
        return entry.key;
      }
    }
    return "Fajr";
  }

  String _formatTo12Hour(String time) {
    try {
      List<String> parts = time.split(":");
      int hour = int.parse(parts[0]);
      int minute = int.parse(parts[1]);

      DateTime tempTime = DateTime(0, 1, 1, hour, minute);
      return DateFormat('hh:mm a').format(tempTime); // Converts to AM/PM format
    } catch (e) {
      print("Error formatting time: $e");
      return "--:--";
    }
  }

  TimeOfDay _parseTime(String time) {
    List<String> parts = time.split(":");
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  bool _isTimeBeforeOrEqual(TimeOfDay t1, TimeOfDay t2) {
    return (t1.hour < t2.hour) ||
        (t1.hour == t2.hour && t1.minute <= t2.minute);
  }

  bool _isTimeAfter(TimeOfDay t1, TimeOfDay t2) {
    return (t1.hour > t2.hour) || (t1.hour == t2.hour && t1.minute > t2.minute);
  }

  @override
  Widget build(BuildContext context) {
    final String phoneNumber = "+923343605129";
    Future<void> _openWhatsApp() async {
    final Uri whatsappUrl = Uri.parse("https://wa.me/$phoneNumber");
    if (!await launchUrl(whatsappUrl, mode: LaunchMode.externalApplication)) {
      print("Could not launch WhatsApp");
    }
  }
    return SafeArea(
      child: Scaffold(
        key: _scaffoldKey, // Assign the key to the Scaffold

        backgroundColor: const Color(0xFF004B4F),
        endDrawer: Drawer(
          width: 250,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blue,
                  Colors.green,
                  Colors.orange,
                  Colors.purple,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                SizedBox(
                  height: 100,
                  child: DrawerHeader(
                    decoration: const BoxDecoration(color: Colors.transparent),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ElevatedButton(
                        //   onPressed: () {
                        //     Navigator.push(
                        //         context,
                        //         MaterialPageRoute(
                        //             builder: (context) => LoginDashboard()));
                        //   },
                        //   style: ElevatedButton.styleFrom(
                        //     backgroundColor: Colors.green,
                        //     foregroundColor: Colors.black,
                        //   ),
                        //   child: const Text('Login'),
                        // ),
                      ],
                    ),
                  ),
                ),
                // ListTile(
                //   leading:
                //       const Icon(Icons.notification_add, color: Colors.white),
                //   title: const Text('Notification',
                //       style: TextStyle(color: Colors.white)),
                //   onTap: () {},
                // ),
                // const Divider(color: Colors.white),
                // ListTile(
                //   leading: const Icon(Icons.person, color: Colors.white),
                //   title: const Text('About Us',
                //       style: TextStyle(color: Colors.white)),
                //   onTap: () {
                //     Navigator.pop(context); // Close the drawer
                //   },
                // ),
                // const Divider(color: Colors.white),
                // ListTile(
                //   leading: const Icon(Icons.settings, color: Colors.white),
                //   title: const Text('Settings',
                //       style: TextStyle(color: Colors.white)),
                //   onTap: () {
                //     Navigator.pop(context); // Close the drawer
                //   },
                // ),
                // const Divider(color: Colors.white),
                // ListTile(
                //   leading: const Icon(Icons.card_giftcard, color: Colors.white),
                //   title:
                //       const Text('Gift', style: TextStyle(color: Colors.white)),
                //   onTap: () {
                //     Navigator.push(context,
                //         MaterialPageRoute(builder: (context) => SpinWheel()));
                //   },
                // ),
                // const Divider(color: Colors.white),
                ListTile(
                  leading: const Icon(Icons.whatshot, color: Colors.white),
                  title: const Text('Whatsapp Support',
                      style: TextStyle(color: Colors.white)),
                  onTap:_openWhatsApp,
                ),
                
                // ListTile(
                //   leading: const Icon(Icons.feedback, color: Colors.white),
                //   title: const Text('Feedback',
                //       style: TextStyle(color: Colors.white)),
                //   onTap: () {},
                // ),
                // const Divider(color: Colors.white),
                // ListTile(
                //   leading: const Icon(Icons.format_quote, color: Colors.white),
                //   title:
                //       const Text('FAQ', style: TextStyle(color: Colors.white)),
                //   onTap: () {},
                // ),
                const Divider(color: Colors.white),
                ListTile(
                  leading: const Icon(Icons.share, color: Colors.white),
                  title: const Text('Share App',
                      style: TextStyle(color: Colors.white)),
                  onTap: _shareScreen
                   // Close the drawer
                  ,
                ),
                // const Divider(color: Colors.white),
                // ListTile(
                //   leading: const Icon(Icons.dark_mode, color: Colors.white),
                //   title: const Text('Dark Mode',
                //       style: TextStyle(color: Colors.white)),
                //   onTap: () {
                //     Navigator.pop(context); // Close the drawer
                //   },
                // ),
              ],
            ),
          ),
        ),

        body: Screenshot(
          controller: screenshotController,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section with Background Image
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Background Image
                    Container(
                      width: double.infinity,
                      height: 250,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/sunrise_background.jpg"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    // Content Overlay
                    Container(
                      width: double.infinity,
                      height: 250,
                      color: Colors.black.withOpacity(0.5), // Dark overlay
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 2),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // AppBar elements at the top of the image
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  icon: Icon(Icons.share,
                                      color: Colors.white, size: 24),
                                  onPressed: _shareScreen,
                                ),

                                // Center Text (Home)
                                Text(
                                  "Home",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                // Menu Icon on the Right (now opens the right-side drawer)
                                IconButton(
                                  icon: Icon(Icons.menu,
                                      color: Colors.white, size: 26),
                                  onPressed: () {
                                    _scaffoldKey.currentState!.openEndDrawer();
                                  },
                                ),
                                // Quran Icon on the Right
                              ],
                            ),
                            SizedBox(height: 20), // Space below AppBar row

                            // Top Row with Date, Location
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(left: 10),
                                      child: Text("Now",
                                          style: TextStyle(
                                              color: Colors.white70,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12)),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(left: 10),
                                      child: Text(nowPrayer,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 20),

                            // Next Prayer Information
                            Padding(
                              padding: EdgeInsets.only(left: 10),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Upcoming",
                                          style: TextStyle(
                                              color: Colors.white70,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12)),
                                      Text("$upcomingPrayer | $upcomingTime",
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18)),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text(currentDay,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14)),
                                      // Text(currentTime,
                                      //     style: TextStyle(
                                      //         color: Colors.white, fontSize: 14)),
                                      Text(currentIslamicDate,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 14)), // Islamic date
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 20),

                            // Sunshine and Sunrise Information
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Text("Sunshine: $sunshine",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 14)),
                                Text("Sunrise: $sunrise",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 14)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // // Search Field Positioned Halfway Below Image
                    // Positioned(
                    //   bottom: -30, // Overlapping the image
                    //   left: MediaQuery.of(context).size.width *
                    //       0.05, // Slight horizontal margin
                    //   child: Container(
                    //     width: MediaQuery.of(context).size.width * 0.9,
                    //     height: 55,
                    //     decoration: BoxDecoration(
                    //       color: Colors.grey.shade900, // Dark background color
                    //       borderRadius: BorderRadius.circular(30),
                    //       boxShadow: [
                    //         BoxShadow(
                    //           color: Colors.black26,
                    //           blurRadius: 8,
                    //           offset: Offset(0, 4),
                    //         ),
                    //       ],
                    //     ),
                    //     child: Row(
                    //       children: [
                    //         // Search Icon on the left
                    //         Padding(
                    //           padding: const EdgeInsets.only(left: 12),
                    //           child: Icon(Icons.search,
                    //               color: Colors.white, size: 24),
                    //         ),

                    //         // Search Text Field
                    //         Expanded(
                    //           child: TextField(
                    //             style: TextStyle(color: Colors.white),
                    //             decoration: InputDecoration(
                    //               hintText: "Search word or ayat in Quran",
                    //               hintStyle: TextStyle(
                    //                   color: Colors.white70, fontSize: 14),
                    //               border: InputBorder.none,
                    //               contentPadding:
                    //                   EdgeInsets.only(left: 10, bottom: 10),
                    //             ),
                    //           ),
                    //         ),

                    //         // Right-side Icons
                    //         Row(
                    //           mainAxisAlignment: MainAxisAlignment.end,
                    //           children: [
                    //             // YouTube Icon
                    //             Padding(
                    //               padding: const EdgeInsets.symmetric(
                    //                   horizontal: 8.0),
                    //               child: Icon(Icons.youtube_searched_for_sharp,
                    //                   color: Colors.white, size: 24),
                    //             ),
                    //             // Microphone Icon
                    //             Padding(
                    //               padding: const EdgeInsets.symmetric(
                    //                   horizontal: 8.0),
                    //               child: Icon(Icons.mic,
                    //                   color: Colors.white, size: 24),
                    //             ),
                    //           ],
                    //         ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ],
                ),

                SizedBox(
                    height:
                        10), // Spacing between search field and next section
                // checkpoin data
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 12.0),
                //   child: Container(
                //     height: 80, // Adjust the height of the card as needed
                //     decoration: BoxDecoration(
                //       color: Colors.grey.shade900, // Dark card background
                //       borderRadius: BorderRadius.circular(12),
                //     ),
                //     child: Row(
                //       crossAxisAlignment: CrossAxisAlignment.center,
                //       children: [
                //         // Circle Avatar on the Left
                //         const Padding(
                //           padding: const EdgeInsets.only(left: 16.0, right: 8.0),
                //           child: CircleAvatar(
                //             radius: 25, // Adjust size of the avatar
                //             backgroundColor: const Color.fromARGB(
                //                 255, 255, 247, 172), // Avatar background color
                //             child: Icon(
                //               Icons.card_giftcard, // Icon inside the CircleAvatar
                //               color: Colors.black,
                //               size: 28,
                //             ),
                //           ),
                //         ),

                //         // Text Section (Title & Subtitle)
                //         const Expanded(
                //           child: Column(
                //             mainAxisAlignment: MainAxisAlignment.center,
                //             crossAxisAlignment: CrossAxisAlignment.start,
                //             children: [
                //               Text(
                //                 "Check Your Point",
                //                 style: TextStyle(
                //                   color: Colors.white,
                //                   fontSize: 14, // Reduced font size
                //                   fontWeight: FontWeight.bold,
                //                 ),
                //               ),
                //             ],
                //           ),
                //         ),

                //         // View Points Button (Reduced Size)
                //         Padding(
                //           padding: const EdgeInsets.only(right: 16.0),
                //           child: Container(
                //             decoration: BoxDecoration(
                //               color: Colors.black, // Black background
                //               border: Border.all(
                //                 color: const Color.fromARGB(
                //                     255, 255, 247, 172), // Yellow border color
                //                 width: 2, // Border width
                //               ),
                //               borderRadius:
                //                   BorderRadius.circular(8), // Rounded corners
                //             ),
                //             child: Padding(
                //               padding: const EdgeInsets.symmetric(
                //                   horizontal: 8.0, vertical: 4.0),
                //               child: Row(
                //                 mainAxisSize:
                //                     MainAxisSize.min, // Wrap content horizontally
                //                 children: [
                //                   Text(
                //                     "View Details",
                //                     style: TextStyle(
                //                       color: Colors.white, // White text color
                //                       fontSize: 14, // Reduced font size
                //                       fontWeight: FontWeight.bold,
                //                     ),
                //                   ),
                //                   SizedBox(
                //                       width: 4), // Space between text and icon
                //                   Icon(
                //                     Icons.arrow_forward_ios, // Forward arrow icon
                //                     color: Colors.white, // White icon color
                //                     size: 12, // Icon size
                //                   ),
                //                 ],
                //               ),
                //             ),
                //           ),
                //         ),
                //       ],
                //     ),
                //   ),
                // ),
                // SizedBox(
                //   height: 20,
                // ),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 12.0),
                //   child: Row(
                //     mainAxisAlignment:
                //         MainAxisAlignment.spaceEvenly, // Distribute evenly
                //     children: [
                //       // Image 1
                //       Image.asset(
                //         'assets/quran.png', // Path to your image
                //         width: 30,
                //         height: 30,
                //         color: Colors.white,
                //       ),
                //       // Image 2
                //       Image.asset(
                //         'assets/daaim.png', // Path to your image
                //         width: 35,
                //         height: 35,
                //         color: Colors.white,
                //       ),
                //       // Image 3
                //       Image.asset(
                //         'assets/calendar.png', // Path to your image
                //         width: 26,
                //         height: 26,
                //         color: Colors.white,
                //       ),
                //       // Image 4
                //       Image.asset(
                //         'assets/alif.png', // Path to your image
                //         width: 30,
                //         height: 30,
                //         color: Colors.white,
                //       ),
                //       // Image 5
                //       Image.asset(
                //           'assets/suuplication.png', // Path to your image
                //           width: 28,
                //           height: 28,
                //           color: Colors.white),
                //     ],
                //   ),
                // ),
                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 12.0),
                //   child: Container(
                //     decoration: BoxDecoration(
                //       color: Colors.grey.shade900, // Dark background
                //       borderRadius: BorderRadius.circular(12),
                //     ),
                //     child: const Padding(
                //       padding: const EdgeInsets.all(12.0),
                //       child: Column(
                //         crossAxisAlignment: CrossAxisAlignment.start,
                //         children: [
                //           // Top Row with Icons
                //           Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             children: [
                //               // Column containing text information
                //               Flexible(
                //                 child: Column(
                //                   crossAxisAlignment: CrossAxisAlignment.start,
                //                   children: [
                //                     Padding(
                //                       padding: EdgeInsets.only(right: 150),
                //                       child: Text(
                //                         "Verse",
                //                         style: TextStyle(
                //                           color: Colors.white,
                //                           fontSize: 18,
                //                         ),
                //                       ),
                //                     ),
                //                     Padding(
                //                       padding: EdgeInsets.only(right: 160),
                //                       child: Text(
                //                         "By GFS",
                //                         style: TextStyle(
                //                           color: Colors.yellow,
                //                           fontSize: 12,
                //                         ),
                //                       ),
                //                     ),
                //                     Padding(
                //                       padding: EdgeInsets.only(right: 10),
                //                       child: Text(
                //                         "Surat-us-Shooaraa[26-209]",
                //                         style: TextStyle(
                //                           color: Colors.white,
                //                         ),
                //                       ),
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //               // Row containing icons (Share and Bookmark)
                //               Row(
                //                 children: [
                //                   Icon(Icons.share,
                //                       color: Colors.white,
                //                       size: 25), // Share icon
                //                   SizedBox(width: 8),
                //                   Icon(Icons.bookmark_border,
                //                       color: Colors.white,
                //                       size: 25), // Bookmark icon
                //                 ],
                //               ),
                //             ],
                //           ),
                //           SizedBox(height: 12),
                //           // Arabic Text
                //           Align(
                //             alignment: Alignment.bottomRight,
                //             child: Padding(
                //               padding: const EdgeInsets.only(right: 10),
                //               child: Text(
                //                 "وَمَا كَانَ اللَّهُ لِيُضِلَّ قَوْمًا",
                //                 style: TextStyle(
                //                   color: Colors.white,
                //                   fontSize: 18,
                //                   fontFamily: "TraditionalArabic",
                //                   fontWeight: FontWeight.bold,
                //                 ),
                //               ),
                //             ),
                //           ),
                //           SizedBox(height: 5),
                //           // Description Text
                //           Align(
                //             alignment: Alignment.bottomRight,
                //             child: Padding(
                //               padding:
                //                   const EdgeInsets.only(right: 10, bottom: 10),
                //               child: Text(
                //                 "محبت میں مرنے والوں کے لئے جنت واجب ہے۔",
                //                 style: TextStyle(
                //                   color: Colors.white70,
                //                   fontSize: 14,
                //                 ),
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade900, // Background for Support Us
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Support Us Title
                          Center(
                            child: Text(
                              "Support Us",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: MediaQuery.of(context).size.width *
                                    0.05, // Responsive font size
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              // Urdu Text with flexible width
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: Text(
                                    "ختم نبوت ایپ – دین کی خدمت میں ہمارا ساتھ دیں! 'ختم نبوت ﷺ ایمان کی بنیاد ہے، اور اس پیغام کو عام کرنا ہر مسلمان کی ذمہ داری!",
                                    textAlign: TextAlign.start,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize:
                                          MediaQuery.of(context).size.width *
                                              0.04, // Responsive font size
                                    ),
                                  ),
                                ),
                              ),
                              // Kaaba Image on the Right
                              Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: Image.asset(
                                  'assets/kaaba.png', // Replace with your Kaaba image path
                                  width: MediaQuery.of(context).size.width *
                                      0.3, // Responsive width
                                  height: MediaQuery.of(context).size.width *
                                      0.35, // Responsive height
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                              height: 12), // Space between text and buttons

                          // Buttons with responsive sizes
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              // Inside Pakistan Button
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green, // Button color
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal:
                                        MediaQuery.of(context).size.width *
                                            0.04, // Responsive padding
                                  ),
                                ),
                                onPressed: () {
                                  // Inside Pakistan action
                                },
                                child: Text(
                                  "Inside Pakistan",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.03, // Responsive font size
                                  ),
                                ),
                              ),
                              SizedBox(width: 12),
                              // Outside Pakistan Button
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green, // Button color
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  padding: EdgeInsets.symmetric(
                                    horizontal:
                                        MediaQuery.of(context).size.width *
                                            0.04, // Responsive padding
                                  ),
                                ),
                                onPressed: () {
                                  // Outside Pakistan action
                                },
                                child: Text(
                                  "Outside Pakistan",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                            0.03, // Responsive font size
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Padding(
                //   padding: const EdgeInsets.symmetric(horizontal: 12.0),
                //   child: Container(
                //     decoration: BoxDecoration(
                //       color: Color.fromARGB(255, 13, 143,
                //           23), // Matching the green background color
                //       borderRadius: BorderRadius.circular(12),
                //     ),
                //     child: Padding(
                //       padding: const EdgeInsets.all(16.0),
                //       child: Column(
                //         crossAxisAlignment: CrossAxisAlignment.start,
                //         children: [
                //           // Title
                //           Text(
                //             "A Precious Gift",
                //             style: TextStyle(
                //               color: Colors.white,
                //               fontSize: MediaQuery.of(context).size.width *
                //                   0.065, // Responsive font size based on screen width
                //               fontWeight: FontWeight.bold,
                //             ),
                //           ),

                //           Row(
                //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //             children: [
                //               // Subtitle
                //               Text(
                //                 "Give your loved ones a\n gift that repays",
                //                 style: TextStyle(
                //                   color: Colors.white70,
                //                   fontSize: MediaQuery.of(context).size.width *
                //                       0.04, // Responsive font size based on screen width
                //                 ),
                //               ),
                //               // Gift Image
                //               Image.asset(
                //                 'assets/gift.png', // Replace with your image path
                //                 width: MediaQuery.of(context).size.width *
                //                     0.25, // Responsive width
                //                 height: MediaQuery.of(context).size.width *
                //                     0.25, // Responsive height
                //                 fit: BoxFit.cover,
                //               ),
                //             ],
                //           ),

                //           // Button
                //           SizedBox(
                //             height: 40,
                //             width: 100,
                //             child: ElevatedButton(
                //               style: ElevatedButton.styleFrom(
                //                 backgroundColor: Color(
                //                     0xFF276949), // Matching the button color
                //                 shape: RoundedRectangleBorder(
                //                   borderRadius: BorderRadius.circular(20),
                //                 ),
                //               ),
                //               onPressed: () {
                //                 // Button action
                //               },
                //               child: Text(
                //                 "Send Gift",
                //                 style: TextStyle(
                //                   color: Colors.white,
                //                   fontSize: MediaQuery.of(context).size.width *
                //                       0.02, // Responsive font size based on screen width
                //                 ),
                //               ),
                //             ),
                //           ),
                //         ],
                //       ),
                //     ),
                //   ),
                // ),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: LayoutBuilder(
        builder: (context, constraints) {
          final isSmallScreen = constraints.maxWidth < 600;

          return Column(
            children: [
              // Row with icons and texts
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: List.generate(4, (index) {
              //     final images = [
              //       "assets/torch.png",
              //       "assets/dua.png",
              //       "assets/islam.png",
              //       "assets/tasbih.png",
              //     ];

              //     final texts = [
              //       "Flashes",
              //       "Supplication",
              //       "Shahadat",
              //       "Tasbeeh",
              //     ];

              //     return Expanded(
              //       child: Padding(
              //         padding: const EdgeInsets.all(8.0),
              //         child: Container(
              //           height: isSmallScreen ? 80 : 100,
              //           decoration: BoxDecoration(
              //             color: Colors.grey.shade800,
              //             borderRadius: BorderRadius.circular(12),
              //             boxShadow: [
              //               BoxShadow(
              //                 color: Colors.grey.withOpacity(0.3),
              //                 spreadRadius: 2,
              //                 blurRadius: 5,
              //                 offset: Offset(0, 3),
              //               ),
              //             ],
              //           ),
              //           child: Column(
              //             mainAxisAlignment: MainAxisAlignment.center,
              //             children: [
              //               Image.asset(
              //                 images[index],
              //                 height: isSmallScreen ? 30 : 40,
              //                 width: isSmallScreen ? 30 : 40,
              //                 fit: BoxFit.cover,
              //                 color: Colors.redAccent,
              //               ),
              //               SizedBox(height: 8),
              //               Text(
              //                 texts[index],
              //                 style: TextStyle(
              //                   color: Colors.white,
              //                   fontSize: isSmallScreen ? 10 : 12,
              //                 ),
              //               ),
              //             ],
              //           ),
              //         ),
              //       ),
              //     );
              //   }),
              // ),
              SizedBox(height: 16),
              // List of Guidance Containers
              GridView.builder(shrinkWrap: true,
                padding: EdgeInsets.all(12),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // Two containers per row
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.9,
                ),
                itemCount: 4,
                itemBuilder: (context, index) {
                  final titles = [
                    "Zakat Guidance",
                    "Prayer Guidance",
                    "Umrah Guidance",
                    "Hajj Guidance"
                  ];
              
                  final images = [
                    "assets/ZAKAT.png",
                    "assets/NAMAZ.png",
                    "assets/umrah.png",
                    "assets/HAJJ.png"
                  ];
              
                  return GestureDetector(
                    onTap: () {
                      // Navigate to the respective screen
                      if (index == 0) {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => ZakatScreen()));
                      } else if (index == 1) {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => Prayerscreen()));
                      } else if (index == 2) {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => HajjGuideScreen()));
                      } else if (index == 3) {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => UmrahGuideScreen()));
                      }
                    },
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
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            images[index],
                            height: 80,
                            width: 80,
                            fit: BoxFit.cover,
                          ),
                          SizedBox(height: 8),
                          Text(
                            titles[index],
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
                ),

                SizedBox(
                  height: 10,
                ),
                // Padding(
                //   padding: const EdgeInsets.all(8.0),
                //   child: LayoutBuilder(
                //     builder: (context, constraints) {
                //       final isSmallScreen = constraints.maxWidth < 600;
                //       final containerHeight = isSmallScreen
                //           ? MediaQuery.of(context).size.height * 0.4
                //           : MediaQuery.of(context).size.height * 0.5;

                //       return Container(
                //         width: double.infinity,
                //         height: containerHeight,
                //         decoration: BoxDecoration(
                //           color: Colors.white,
                //           borderRadius: BorderRadius.circular(16),
                //           border: Border.all(
                //               color: Colors.green, width: 4), // Green border
                //           boxShadow: [
                //             BoxShadow(
                //               color: Colors.black26,
                //               blurRadius: 8,
                //               offset: Offset(0, 4),
                //             ),
                //           ],
                //         ),
                //         child: Column(
                //           children: [
                //             Expanded(
                //               flex: 4,
                //               child: Container(
                //                 decoration: BoxDecoration(
                //                   borderRadius: BorderRadius.vertical(
                //                       top: Radius.circular(16)),
                //                   image: DecorationImage(
                //                     image: AssetImage('assets/flash.jpeg'),
                //                     fit: BoxFit.cover,
                //                   ),
                //                 ),
                //               ),
                //             ),
                //             Expanded(
                //               flex: 2,
                //               child: Padding(
                //                 padding: const EdgeInsets.all(16.0),
                //                 child: Column(
                //                   children: [
                //                     Text(
                //                       "رَبَّنَا تَقَبَّلْ مِنَّا",
                //                       style: TextStyle(
                //                         fontSize: isSmallScreen ? 18 : 22,
                //                         fontWeight: FontWeight.bold,
                //                         color: Colors.black,
                //                       ),
                //                       textAlign: TextAlign.center,
                //                     ),
                //                     SizedBox(height: isSmallScreen ? 8 : 10),
                //                     Text(
                //                       "(Oh Allah, accept it from us)",
                //                       style: TextStyle(
                //                         fontSize: isSmallScreen ? 14 : 16,
                //                         color: Colors.grey[700],
                //                       ),
                //                       textAlign: TextAlign.center,
                //                     ),
                //                   ],
                //                 ),
                //               ),
                //             ),
                //             Padding(
                //               padding: const EdgeInsets.symmetric(vertical: 0.0),
                //               child: Row(
                //                 mainAxisAlignment: MainAxisAlignment.spaceAround,
                //                 children: [
                //                   IconButton(
                //                     icon: Icon(Icons.share, color: Colors.green),
                //                     onPressed: () {},
                //                   ),
                //                   IconButton(
                //                     icon:
                //                         Icon(Icons.save_alt, color: Colors.blue),
                //                     onPressed: () {},
                //                   ),
                //                   IconButton(
                //                     icon: Icon(Icons.favorite, color: Colors.red),
                //                     onPressed: () {},
                //                   ),
                //                 ],
                //               ),
                //             ),
                //           ],
                //         ),
                //       );
                //     },
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


Widget _buildMenuItem(String title, IconData icon) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      CircleAvatar(
        backgroundColor: Color(0xFF013F4E),
        child: Icon(icon, color: Colors.white),
      ),
      SizedBox(height: 8),
      Text(
        title,
        style: TextStyle(
            color: Color(0xFF013F4E),
            fontSize: 14,
            fontWeight: FontWeight.bold),
      ),
    ],
  );
}

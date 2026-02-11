import 'package:flutter/material.dart';
import 'package:islam/bottomnaviagtionscreen/More.dart';
import 'package:islam/bottomnaviagtionscreen/Social.dart';
import 'package:islam/bottomnaviagtionscreen/hadith.dart';
import 'package:islam/bottomnaviagtionscreen/homescreen.dart';
import 'package:islam/bottomnaviagtionscreen/quran.dart';

class Dashborad extends StatefulWidget {
  const Dashborad({super.key});

  @override
  State<Dashborad> createState() => _DashboradState();
}

class _DashboradState extends State<Dashborad> {
  final _pageController = PageController(initialPage: 2);
  int _currentIndex = 2;

  /// List of pages for bottom navigation
  final List<Widget> bottomBarPages = [
    const Quranapp(),
    const HadithApp(),
    const IbaadaatApp(),
    const SocialLive(),
    MoreDart(),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<bool> _onWillPop() async {
    if (_currentIndex != 2) {
      // Navigate to the Home tab if not already there
      setState(() {
        _currentIndex = 2;
      });
      _pageController.jumpToPage(2);
      return false; // Prevent the app from closing
    }
    // If already on the Home tab, allow the app to close
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        extendBody:
            true, // Allows content to extend under the bottom navigation bar
        body: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: bottomBarPages,
        ),
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            splashColor: Colors.transparent, // Remove ripple effect
            highlightColor: Colors.transparent, // Remove highlight effect
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.black, // Set the background color
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
              _pageController.jumpToPage(index);
            },
            selectedItemColor:
                Colors.grey, // Keep selected and unselected colors the same
            unselectedItemColor: Colors.white, // To ensure no color change
            showSelectedLabels: true, // Show labels for selected items
            showUnselectedLabels: true, // Show labels for unselected items
            type: BottomNavigationBarType.fixed, // Prevent shifting effect
            elevation: 0, // Remove shadow
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.menu_book), // Quran icon
                label: 'Quran',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.menu), // Hadith icon
                label: 'Hadith',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.home), // Home icon
                label: 'Home',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.live_tv),
                label: 'Social',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.more_horiz), // More icon
                label: 'More',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

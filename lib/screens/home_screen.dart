import 'package:belicano_mobprog/widgets/notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:belicano_mobprog/constants.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import '../screens/newsfeed_screen.dart';
import '../widgets/custom_font.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    //ENHANCEMENT #2***** lab 2
    //ENHANCEMENT #4***** lab 2
    String appBarTitle = _selectedIndex == 0
        ? 'facebark'
        : _selectedIndex == 1
        ? 'Notifications'
        //ENHANCEMENT #1***** lab 3
        : 'Mark Antonio A. Belicano';
    Color titleColor = _selectedIndex == 0
        ? FB_TEXT_COLOR_WHITE
        : _selectedIndex == 1
        ? FB_TEXT_COLOR_WHITE
        : FB_TEXT_COLOR_WHITE;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: FB_LIGHT_BLUE,
        shadowColor: FB_TEXT_COLOR_WHITE,
        elevation: 2,
        title: CustomFont(
          text: appBarTitle,
          fontSize: ScreenUtil().setSp(25),
          color: titleColor,
          fontFamily: 'Klavika',
        ),
      ),
      body: PageView(
        controller: _pageController,
        children: const <Widget>[
          NewsFeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: FB_LIGHT_BLUE,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          //ENHANCEMENT #3***** lab 2
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: FB_TEXT_COLOR_WHITE,
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    if (value >= 0 && value <= 2) {
      setState(() {
        _selectedIndex = value;
      });
      _pageController.jumpToPage(value);
    }
  }
}


import 'package:flutter/material.dart';

import 'newsfeed_screen.dart';
import 'notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    NewsfeedScreen(),
    NotificationScreen(),
    Center(
      child: Text(
        'Welcome to your Profile!',
        style: TextStyle(fontSize: 20),
      ),
    ),
  ];

  final List<String> titles = [
    'fishbook',
    'Notifications',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          titles[selectedIndex],
          style: TextStyle(
            color: selectedIndex == 0
                ? const Color(0xFF1877F2)
                : Colors.black,
            fontSize: selectedIndex == 0 ? 28 : 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: selectedIndex == 0
            ? const [
                Icon(Icons.search, color: Colors.black),
                SizedBox(width: 20),
                Icon(Icons.messenger_outline, color: Colors.black),
                SizedBox(width: 15),
              ]
            : null,
      ),

      body: screens[selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedItemColor: const Color(0xFF1877F2),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

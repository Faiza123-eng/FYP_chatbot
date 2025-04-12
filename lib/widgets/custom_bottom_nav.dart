// lib/widgets/custom_bottom_nav.dart
import 'package:flutter/material.dart';
import 'package:heartheard/ChatPage.dart';
import 'package:heartheard/FavoritePage.dart';
import 'package:heartheard/HomeScreen.dart';
import 'package:heartheard/SearchPage.dart';
import 'package:heartheard/view_profile_page.dart';




class CustomBottomNav extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNav({super.key, required this.currentIndex});

  void _onTabTapped(BuildContext context, int index) {
    if (index == currentIndex) return;

    Widget targetPage;
    switch (index) {
      case 0:
        targetPage = HomeScreen();
        break;
      case 1:
        targetPage = const Favoritepage();
        break;
      case 2:
        targetPage = const Searchpage();
        break;
      case 3:
        targetPage = const Chatpage();
        break;
      case 4:
        targetPage = const ViewProfilePage();
        break;
      default:
        return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => targetPage),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: BottomNavigationBar(
        backgroundColor: Colors.transparent,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white60,
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        onTap: (index) => _onTabTapped(context, index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: ''),
          BottomNavigationBarItem(
            icon: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.white,
              child: Icon(Icons.search, color: Colors.green, size: 20),
            ),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
        ],
      ),
    );
  }
}

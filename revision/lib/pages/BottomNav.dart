import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:revision/pages/HomePage.dart';
import 'package:revision/pages/Order.dart';
import 'package:revision/pages/Profile.dart';
import 'package:revision/pages/Wallet.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  int currentIndex = 0;

  final List<Widget> pages = const [
    Homepage(),
    Order(),
    Profile(),
    Wallet(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 65,
        backgroundColor: Colors.white,
        color: Colors.black,
        animationDuration: const Duration(milliseconds: 500),
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          Icon(Icons.home, size: 25, color: Colors.white),
          Icon(Icons.shopping_bag, size: 25, color: Colors.white),
          Icon(Icons.person, size: 25, color: Colors.white),
          Icon(Icons.account_balance_wallet, size: 25, color: Colors.white),
        ],
      ),
      body: pages[currentIndex],
    );
  }
}

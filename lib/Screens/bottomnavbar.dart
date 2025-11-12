import 'package:flutter/material.dart';
import 'package:hawkit/pages/earnpage.dart';
import 'package:hawkit/pages/homepage.dart';
import 'package:hawkit/pages/marketpage.dart';
import 'package:hawkit/pages/morepage.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  final List<Widget> pages = const [
    Homepage(),
    Earnpage(),
    Center(child: Text('Advertise Page')),
    Marketpage(),
    Morepage(),
  ];

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF6C5CE7),
        unselectedItemColor: Colors.grey,
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'Earn'),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Advertise',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Market',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    );
  }
}

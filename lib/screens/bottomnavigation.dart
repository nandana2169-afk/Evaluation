import 'package:flutter/material.dart';
import 'package:thexamshun/post/user.dart';
import 'package:thexamshun/screens/homescreen.dart';

class Bottom extends StatefulWidget {
  const Bottom({super.key});

  @override
  State<Bottom> createState() => _BottonbState();
}

class _BottonbState extends State<Bottom> {
  final List<Widget> pages = [Homescreen(), Reg()];
  int selectedindex = 0;
  void itemtap(int index) {
    setState(() {
      selectedindex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'User',
          ),
        ],
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.black,
        showSelectedLabels: true,
        currentIndex: selectedindex,
        onTap: itemtap,
      ),
      body: pages[selectedindex],
    );
  }
}

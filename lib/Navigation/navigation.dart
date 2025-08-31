import 'package:flutter/material.dart';
import 'package:google_nav_bar/google_nav_bar.dart';


import '../mainscreen/BusRoute.dart';


class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex = 0; // fixed naming convention

  // Typed list of widgets for pages
  final List<Widget> screens = [
    BusRouteScreen(),

    Scaffold(),Scaffold(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: screens[currentIndex], // show selected screen

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 35),
        child: GNav(
          backgroundColor: Colors.white,
          activeColor: Colors.white,
          tabBackgroundColor: Colors.amber,
          gap: 8,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
          tabMargin: const EdgeInsets.all(5),
          onTabChange: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          tabs: const [
            GButton(icon: Icons.bus_alert_rounded, text: "Bus Route"),
            GButton(icon: Icons.account_box, text: "Profile"),

          ],
        ),
      ),
    );
  }
}

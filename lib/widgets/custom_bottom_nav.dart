import 'package:flutter/material.dart';

import '../screens/home_screen.dart';
import '../screens/gallery_screen.dart';
import '../screens/calendar_screen.dart';
import '../screens/map_screen.dart';
import '../screens/profile_screen.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: currentIndex,

      onDestinationSelected: (index) {

        if (index == currentIndex) return;

        Widget page;

        switch (index) {
          case 0:
            page = const HomeScreen();
            break;

          case 1:
            page = const GalleryScreen();
            break;

          case 2:
            page = const CalendarScreen();
            break;

          case 3:
            page = const MapScreen();
            break;

          case 4:
            page = const ProfileScreen();
            break;

          default:
            page = const HomeScreen();
        }

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => page,
          ),
        );
      },

      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home),
          label: "Home",
        ),

        NavigationDestination(
          icon: Icon(Icons.photo),
          label: "Gallery",
        ),

        NavigationDestination(
          icon: Icon(Icons.calendar_month),
          label: "Calendar",
        ),

        NavigationDestination(
          icon: Icon(Icons.map),
          label: "Map",
        ),

        NavigationDestination(
          icon: Icon(Icons.person),
          label: "Profile",
        ),
      ],
    );
  }
}
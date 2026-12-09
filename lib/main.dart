
import 'package:fitpulse/HomePageWidgets/HomePage.dart';
import 'package:fitpulse/WorkoutPageWidgets/WourkoutPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const FitPulseApp());
}

class FitPulseApp extends StatefulWidget {
  const FitPulseApp({super.key});

  @override
  State<FitPulseApp> createState() => _FitPulseAppState();
}

class _FitPulseAppState extends State<FitPulseApp> {

  // Keeps track of the currently selected navigation tab.
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {

    // Stores the main pages displayed through the bottom navigation bar.
    List<Widget> pages = [
      Homepage(),
      Wourkoutspage(),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 221, 250, 221),

        // Displays the page corresponding to the selected navigation tab.
        body: pages[selectedIndex],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex,

          // Updates the selected tab and rebuilds the UI.
          onTap: (index) {
            setState(() {
              selectedIndex = index;
            });
          },

          // Defines the available navigation tabs.
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.sports),
              label: "Workouts",
            ),
          ],
        ),
      ),
    );
  }
}

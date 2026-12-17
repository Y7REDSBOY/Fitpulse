import 'package:fitpulse/HomePageWidgets/HomePage.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/CurrentPageClass.dart';
import 'package:fitpulse/WorkoutCreationPage/WorkoutCreationMainPage.dart';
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
  // Keeps track of the currently selected navigation tab
  Widget? FloatingActionButtonWidget;

  int AppbarCurrentIndex = Currentpageclass.currentPageIndex;

  BottomNavigationBar? bottom_navigation_bar;

  @override
  Widget build(BuildContext context) {
    // Stores the main pages displayed through the bottom navigation bar.
    List<Widget> pages = [Homepage(true), Wourkoutspage()];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          if (Currentpageclass.currentPageIndex != 1 &&
              Currentpageclass.currentPageIndex != 0) {
            bottom_navigation_bar = null;
          } else {
            bottom_navigation_bar = BottomNavigationBar(
              currentIndex: AppbarCurrentIndex,

              // Updates the selected tab and rebuilds the UI.
              onTap: (index) {
                setState(() {
                  AppbarCurrentIndex = index;
                  Currentpageclass.currentPageIndex = AppbarCurrentIndex;
                });
              },

              // Defines the available navigation tabs.
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
                BottomNavigationBarItem(
                  icon: Icon(Icons.sports),
                  label: "Workouts",
                ),
              ],
            );
          }

          if (Currentpageclass.currentPageIndex == 0) {
            FloatingActionButtonWidget = FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Workoutcreationmainpage(),
                  ),
                );
              },
              child: Icon(Icons.add),
            );
          } else {
            FloatingActionButtonWidget = null;
          }
          return Scaffold(
            backgroundColor: const Color.fromARGB(255, 221, 250, 221),

            // Displays the page corresponding to the selected navigation tab.
            body: pages[Currentpageclass.currentPageIndex],

            bottomNavigationBar: bottom_navigation_bar,
            floatingActionButton: FloatingActionButtonWidget,
          );
        },
      ),
    );
  }
}

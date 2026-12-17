import 'package:fitpulse/HomePageWidgets/FitPulseCustomAppbar.dart';
import 'package:fitpulse/HomePageWidgets/InfoCard.dart';
import 'package:fitpulse/HomePageWidgets/UserWeeklyProgress.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/PrototypeWorkouts.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutCategoryEnum.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutClass.dart';
import 'package:fitpulse/WorkOutCard.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  final bool shouldRebuildPage;
  const Homepage(this.shouldRebuildPage, {super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    void rebuildUi() {
      setState(() {});
      print(Prototypeworkouts.finished_workouts);
    }

    if (widget.shouldRebuildPage == true) {
      rebuildUi();
      Prototypeworkouts.set_finished_workouts();
      Prototypeworkouts.set_notYetFinished_workouts();
    }

    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Displays the app's custom homepage app bar (i could use the traditional AppBar() class but a custom one is more flexible and gives me more options).
            SingleChildScrollView(
              child: Column(
                children: [
                  FitPulseCustomAppBar(),

                  SizedBox(height: 20),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 12, right: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Greets the user when they open the homepage (hardcoded name for now).
                          Text(
                            "Good Morning Yousef",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 27,
                              fontWeight: FontWeight.w900,
                            ),
                          ),

                          SizedBox(height: 5),

                          // Displays the current date Hardcoded name for now).
                          Text("Sunday, 23rd September 2026"),

                          SizedBox(height: 30),

                          // Displays an overview of the user's fitness statistics.
                          Row(
                            children: [
                              Infocard(
                                "Workouts",
                                Icon(
                                  Icons.local_fire_department,
                                  color: Colors.red,
                                ),
                                Prototypeworkouts.workouts.length.toString(),
                                const Color.fromARGB(255, 169, 228, 255),
                              ),
                              SizedBox(width: 10),
                              Infocard(
                                "minutes",
                                Icon(Icons.timer, color: Colors.orange),
                                165.toString(),
                                const Color.fromARGB(255, 253, 213, 153),
                              ),
                              SizedBox(width: 10),
                              Infocard(
                                "Streak",
                                Icon(
                                  Icons.calendar_month,
                                  color: Colors.purple,
                                ),
                                Prototypeworkouts.finished_workouts.length
                                    .toString(),
                                const Color.fromARGB(255, 214, 130, 229),
                              ),
                            ],
                          ),

                          SizedBox(height: 25),

                          // Shows the user's progress toward their weekly workout goal.
                          UserWeeklyProgressWidget(),

                          SizedBox(height: 30),

                          // Introduces the workouts the user has not completed yet.
                          Text(
                            "This week's workouts",
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),

                          SizedBox(height: 2),

                          // Dynamically displays the user's remaining workouts.
                          if (Prototypeworkouts.workouts.length > 0)
                            ListView.builder(
                              physics: ScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: Prototypeworkouts.workouts.length,
                              itemBuilder: (context, index) {
                                // Retrieves the workout at the current list index.
                                Workout current_workout =
                                    Prototypeworkouts.workouts[index];

                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Workoutcard(current_workout),
                                );
                              },
                            )
                          else
                            Padding(
                              padding: EdgeInsets.only(top: 10),
                              child: Center(
                                child: Text(
                                  "No workouts yet. Click on the + button to add workouts",
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

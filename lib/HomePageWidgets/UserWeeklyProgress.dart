
import 'package:fitpulse/NonWidgetClassesAndEnums/PrototypeWorkouts.dart';
import 'package:flutter/material.dart';

class UserWeeklyProgressWidget extends StatelessWidget { // the data you will see here is hard coded
  const UserWeeklyProgressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Displays the user's weekly workout completion progress.
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 70,
                    width: 70,
                    child: CircularProgressIndicator(
                      strokeWidth: 10,

                      // Calculates the completed workout ratio against the weekly goal of 5.
                      value: Prototypeworkouts.workouts.length == 0?  0 : Prototypeworkouts.finished_workouts.length
                              .toDouble() /
                          Prototypeworkouts.workouts.length,
                          
                      backgroundColor: Colors.grey,
                      color: Colors.purple,
                    ),
                  ),

                  // Displays the number of completed workouts out of the weekly goal.
                  Text(Prototypeworkouts.workouts.length == 0 ? "0/0" : "${Prototypeworkouts.finished_workouts.length}/${Prototypeworkouts.workouts.length}",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 30),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Identifies the user's weekly fitness target.
                  const Text(
                    "Weekly goal",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 20,
                    ),
                  ),

                  // Displays the number of workouts remaining to reach the goal.
                  Text(
                    "${Prototypeworkouts.not_yet_finished_workouts.length} workouts left",
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

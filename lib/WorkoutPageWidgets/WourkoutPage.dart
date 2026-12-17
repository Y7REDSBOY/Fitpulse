import 'package:fitpulse/NonWidgetClassesAndEnums/PrototypeWorkouts.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutClass.dart';
import 'package:fitpulse/WorkOutCard.dart';
import 'package:fitpulse/WorkoutCreationPage/ImagePickerWidget.dart';
import 'package:flutter/material.dart';

class Wourkoutspage extends StatelessWidget {
  const Wourkoutspage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 12, top: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Worukouts", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 25)),
          ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount:
                        Prototypeworkouts.workouts.length,
                    itemBuilder: (context, index) {
                      Workout current_workout =
                          Prototypeworkouts.workouts[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10, right: 12),
                        child:  Workoutcard(current_workout));
                    },
                  ),

        ],
      ),
    );
  }
}
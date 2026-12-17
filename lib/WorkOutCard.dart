import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutClass.dart';
import 'package:fitpulse/WorkoOutDetailsPage/WorkuoutDetailsPage.dart';
import 'package:flutter/material.dart';

class Workoutcard extends StatelessWidget {
  final Workout current_workout;
  const Workoutcard(this.current_workout, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: MaterialButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Workuoutdetailspage(current_workout),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Row(
            children: [
              Image.file(current_workout.workoutImageFile, height: 75, width: 90,),
              SizedBox(width: 30),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    current_workout.name,
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 17),
                  ),
                  Text(
                    current_workout.durationMinutes.toString(),
                    style: TextStyle(fontSize: 15),
                  ),
                ],
              ),
              Spacer(),
              Padding(
                padding: EdgeInsets.only(right: 10),
                child: Text(
                  current_workout.isDone == true
                      ? "Completed"
                      : "Not completed",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

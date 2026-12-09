import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutCategoryEnum.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutClass.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Prototypeworkouts {

// hardcoded data  

  static List<Workout> workouts = [
    new Workout(
      "Chest press",
      WorkoutCategory.Chest,
      CircleAvatar(radius: 23, backgroundColor: Colors.purple, child: Icon(FontAwesomeIcons.weightHanging, color: const Color.fromARGB(255, 228, 174, 209),)),
      10,
      false,
    ),
    new Workout(
      "Dumbell Bicep Curl",
      WorkoutCategory.Chest,
      CircleAvatar(radius: 23,backgroundColor: Colors.blue, child: Icon(FontAwesomeIcons.weightHanging, color: const Color.fromARGB(255, 163, 172, 245),)),
      15,
      true,
    ),
    new Workout(
      "Lateral Raises",
      WorkoutCategory.Shoulder,
      CircleAvatar(radius: 23,backgroundColor: Colors.green, child: Icon(FontAwesomeIcons.weightHanging, color: const Color.fromARGB(255, 139, 239, 190),)),
      20,
      false,
    ),
    new Workout(
      "Face Pulls",
      WorkoutCategory.Shoulder,
      CircleAvatar(radius: 23, backgroundColor:  Colors.red, child: Icon(FontAwesomeIcons.weightHanging, color: const Color.fromARGB(255, 195, 135, 135),)),
      7,
      true,
    ),
    new Workout(
      "Lat Pulldown",
      WorkoutCategory.Back,
      CircleAvatar(radius: 23, backgroundColor: Colors.yellow, child: Icon(FontAwesomeIcons.weightHanging, color: const Color.fromARGB(255, 0, 0, 0),)),
      12,
      true,
    ),
  ];

  static List<Workout> finished_workouts = workouts.where(
    (workout) {
      return workout.isDone == true;
    },
  ).toList();

  static List<Workout> not_yet_finished_workouts = workouts.where(
    (workout) {
      return workout.isDone == false;
    },
  ).toList();
}

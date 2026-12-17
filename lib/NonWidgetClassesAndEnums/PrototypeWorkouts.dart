import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutCategoryEnum.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutClass.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Prototypeworkouts {
  // hardcoded data

  static List<Workout> workouts = [];

  static List<Workout> finished_workouts = [];

  static List<Workout> not_yet_finished_workouts = workouts.where((workout) {
    return workout.isDone == false;
  }).toList();

  static void set_finished_workouts() {
    finished_workouts = workouts.where((workout) {
      return workout.isDone == true;
    }).toList();
  }

  static void set_notYetFinished_workouts() {
    not_yet_finished_workouts = workouts.where((workout) {
      return workout.isDone == false;
    }).toList();
  }
}

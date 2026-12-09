import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutCategoryEnum.dart';
import 'package:flutter/material.dart';

class Workout {
  String name;
  WorkoutCategory category;
  CircleAvatar workoutIcon;
  int durationMinutes;
  bool isDone;

  Workout(this.name, this.category, this.workoutIcon, this.durationMinutes, this.isDone);
}

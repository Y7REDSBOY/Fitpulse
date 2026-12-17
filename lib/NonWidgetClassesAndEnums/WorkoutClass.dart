import 'dart:io';

import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutCategoryEnum.dart';
import 'package:flutter/material.dart';

class Workout {
  String name;
  WorkoutCategory category;
  File workoutImageFile;
  int durationMinutes;
  bool isDone;

  Workout(this.name, this.category, this.workoutImageFile, this.durationMinutes, this.isDone);
}

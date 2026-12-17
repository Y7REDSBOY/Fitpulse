import 'package:flutter/material.dart';

class Workoutcreationpagetopsection extends StatelessWidget {
  const Workoutcreationpagetopsection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12, right: 12),
      child: Align(
                alignment: Alignment.centerLeft,
                child: Text("Create new workout", style: TextStyle(fontWeight: FontWeight.w900 ,fontSize: 25),),
              ),
    );
  }
}
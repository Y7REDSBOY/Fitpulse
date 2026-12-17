import 'package:fitpulse/HomePageWidgets/HomePage.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutClass.dart';
import 'package:fitpulse/main.dart';
import 'package:flutter/material.dart';

class Workuoutdetailspage extends StatefulWidget {
  final Workout current_workout;
  const Workuoutdetailspage(this.current_workout, {super.key});

  @override
  State<Workuoutdetailspage> createState() => _WoruoutdetailspageState();
}

class _WoruoutdetailspageState extends State<Workuoutdetailspage> {
  bool? hasDoneWorkout;

  @override
  void initState() {
    // TODO: implement initState
    hasDoneWorkout = widget.current_workout.isDone;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 221, 250, 221),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            leading: Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  tooltip: 'Back',
                  icon: const Icon(Icons.arrow_back,),
                ),
              ),
            ),

            expandedHeight: 400,
            flexibleSpace: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  child: Image.file(
                    widget.current_workout.workoutImageFile,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const ColoredBox(
                          color: Colors.red,
                          child: Center(
                            child: Icon(
                              Icons.sports_soccer,
                              color: Colors.white,
                              size: 48,
                            ),
                          ),
                        ),
                  ),
                ),
                Positioned(
                  left: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          widget.current_workout.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 50,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(left: 12, top: 40),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Category",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      widget.current_workout.category.name,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 30,
                      ),
                    ),
                    SizedBox(height: 50),
                    Text(
                      "Workout Duration",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      "${widget.current_workout.durationMinutes.toString()} minutes",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 30,
                      ),
                    ),
                    SizedBox(height: 60),
                    Text(
                      "Check the checkbox if you have completed the workout",
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 5),
                    Row(
                      children: [
                        Checkbox(
                          value: hasDoneWorkout,
                          onChanged: (value) {
                            setState(() {
                              hasDoneWorkout = value ?? false;
                            });
                          },
                        ),

                        
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),
          child: MaterialButton(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            color: Colors.green,
            onPressed: () {
              widget.current_workout.isDone = hasDoneWorkout!;

              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => FitPulseApp()),
              );
            },
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),
              child: Text(
                "Save",
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

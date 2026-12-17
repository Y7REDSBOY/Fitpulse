import 'package:fitpulse/NonWidgetClassesAndEnums/CurrentPageClass.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/PrototypeWorkouts.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutCategoryEnum.dart';
import 'package:fitpulse/NonWidgetClassesAndEnums/WorkoutClass.dart';
import 'package:fitpulse/WorkoutCreationPage/ImagePickerWidget.dart';
import 'package:fitpulse/WorkoutCreationPage/WorkoutCreationPageTopSection.dart';
import 'package:fitpulse/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Workoutcreationmainpage extends StatefulWidget {
  const Workoutcreationmainpage({super.key});

  @override
  State<Workoutcreationmainpage> createState() =>
      _WorkoutcreationmainpageState();
}

class _WorkoutcreationmainpageState extends State<Workoutcreationmainpage> {
  final TextEditingController WorkoutNameTextFieldValue = TextEditingController();
  final TextEditingController WorkoutDurationTextFieldValue =
      TextEditingController();

  var WorkoutCategoryDropdownButtonValue;

  final GlobalKey<ImagepickerwidgetState> ImagePickerKey =
      GlobalKey<ImagepickerwidgetState>();

  final _formKey = GlobalKey<FormState>();

  WorkoutCategory? selected_category;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(255, 221, 250, 221),
        body: Container(
        child: Padding(
          padding: EdgeInsets.only(top: 50),
          child: Column(
            children: [
              Workoutcreationpagetopsection(),
              SizedBox(height: 30),
              Expanded(
                // I used this value to prevent overflowing (i will make sure to rescale the ui as soon as i finish the rest of the tasks)
                child: Padding(
                  padding: const EdgeInsets.only(left: 12, right: 12),
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text("Workout name"),
                              ),
                              SizedBox(height: 2),
                              TextFormField(
                                controller: WorkoutNameTextFieldValue,
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  hintText: "Enter the workout's name",
                                ),
      
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Please Enter a valid name";
                                  }
      
                                  return null;
                                },
                              ),
      
                              SizedBox(height: 35),
      
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text("Workout Category (targeted muscle)"),
                              ),
      
                              SizedBox(height: 2),
      
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 1.5,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: DropdownButtonFormField<WorkoutCategory>(
                                    onChanged: (value) {
                                      setState(() {
                                        selected_category = value;
                                      });
                                    },
      
                                    value: selected_category,
      
                                    validator: (value) {
                                      if (value == null) {
                                        return "Choose a workout category";
                                      }
      
                                      return null;
                                    },
      
                                    hint: Text("Enter workout category"),
      
                                    items: WorkoutCategory.values.map((category) {
                                      return DropdownMenuItem<WorkoutCategory>(
                                        child: Text(category.name.toString()),
                                        value: category,
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ),
      
                              SizedBox(height: 35),
      
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text("Workout Duration"),
                              ),
      
                              SizedBox(height: 2),
      
                              TextFormField(
                                keyboardType: TextInputType.number,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                ],
                                controller: WorkoutDurationTextFieldValue,
      
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  hintText: "Enter the workout's duration",
                                ),
      
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Enter the workout's duration";
                                  }
      
                                  return null;
                                },
                              ),
      
                              SizedBox(height: 35),
      
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(width: 1.2),
                                  ),
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Workout Image (An image to represent the workout)",
                                          ),
      
                                          SizedBox(height: 2),
                                          Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              borderRadius: BorderRadius.circular(
                                                15,
                                              ),
                                            ),
      
                                            child: Imagepickerwidget(
                                              key: ImagePickerKey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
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
              ),
      
              Container(
                color: Colors.white,
                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 30),
                  child: MaterialButton(
                    color: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate() &&
                          ImagePickerKey.currentState!.validateImage() == true) {
                        Prototypeworkouts.workouts.add(
                          Workout(
                            WorkoutNameTextFieldValue!.text,
                            selected_category!,
                            ImagePickerKey.currentState!.selectedImage!,
                            int.parse(WorkoutDurationTextFieldValue!.text),
                            false,
                          ),
                        );
      
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => FitPulseApp()),
                        );
                      }
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                      child: Text(
                        "Create Workout",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      )
    );
  }
}


import 'package:flutter/material.dart';

class FitPulseCustomAppBar extends StatelessWidget {
  const FitPulseCustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20, bottom: 5),
              child: Row(
                children: [
                  // Displays the FitPulse app name.
                  Text(
                    "FitPulse",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 25,
                      color: Colors.black,
                    ),
                  ),

                  // Pushes the notification and profile icons to the right.
                  Spacer(),

                  Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Row(
                      children: [
                        // Provides access to user notifications.
                        IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.notifications),
                        ),

                        // Displays the user's profile picture. (a prototype google image for now)
                        CircleAvatar(
                          radius: 17.5,
                          backgroundImage: NetworkImage(
                            "https://tse2.mm.bing.net/th/id/OIP.TYh56yk7E_rOVgeSRlo-UwHaJQ?r=0&w=564&h=705&rs=1&pid=ImgDetMain&o=7&rm=3",
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

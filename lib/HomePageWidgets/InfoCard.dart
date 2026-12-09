
import 'package:flutter/material.dart'; // Most of you data you will see here is hardcoded

class Infocard extends StatelessWidget {
  // Stores the information category displayed on the card.
  final String info_type;

  // Icon representing the information category.
  final Icon info_icon;

  // Stores the numerical value or quantity displayed.
  final String quantity;

  // Defines the card's background color.
  final Color card_color;

  const Infocard(
    this.info_type,
    this.info_icon,
    this.quantity,
    this.card_color,
    {super.key}
  );

  @override
  Widget build(BuildContext context) {
    return Card(
      color: card_color,
      child: Padding(
        padding: const EdgeInsets.all(23.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Displays the category icon.
                info_icon,

                SizedBox(width: 5),

                // Displays the corresponding quantity.
                Text(
                  quantity,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 22,
                  ),
                ),
              ],
            ),

            SizedBox(height: 5),

            // Displays the information category's name.
            Text(
              info_type,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:nutrition_app/screens/home/UI/widgets/icon_toggle_widget.dart';

class SessionSelectorWidget extends StatelessWidget {
  const SessionSelectorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 70,
        width: 330,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color.fromARGB(255, 212, 212, 212)),
          color: Colors.white
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
            children: [
              IconToggleWidget(emptyIcon: Icons.radio_button_off, filledIcon: Icons.radio_button_on),
              SizedBox(width: 20),
              Text("60 minutes",style: TextStyle(
                fontWeight: FontWeight.w500,
              ),)
            ],
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Column(
                children: [
                  Text('from \$49'),
                  Text(
                    '/session',
                    style: TextStyle(
                      color: Colors.grey,
                    ),)
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
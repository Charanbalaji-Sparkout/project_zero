import 'package:flutter/material.dart';
import 'package:nutrition_app/screens/home/UI/sections/about_section_widget.dart';
import 'package:nutrition_app/screens/home/UI/sections/session_selector_section_widget.dart';
import 'package:nutrition_app/screens/home/UI/sections/home_top_section_widget.dart';
import 'package:nutrition_app/screens/home/UI/sections/team_section_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero section
            HomeTopStack(),

            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                'Choose your duration',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
              ),
            ),

            SizedBox(height: 25),

            SessionSelectorWidget(),

            SizedBox(height: 25),
            
            AboutSectionWidget(),

            TeamSectionWidget(),
            
            AboutSectionWidget(),

            TeamSectionWidget(),
          ],
        ),
      ),
    );
  }
}

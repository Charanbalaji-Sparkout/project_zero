import 'package:flutter/material.dart';
import 'package:nutrition_app/screens/home/UI/widgets/expandable_widget.dart';

class AboutSectionWidget extends StatelessWidget {
  const AboutSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ExpandableSection(
              title: 'About this service',
              paragraph:
                  "Work 1-on-1 with a certified nutritionist who will design a plan that works for your lifestyle and goals. Whether you want to lose weight, gain energy, or simply eat healthier, our experts provide practical, science-backed strategies you can follow with ease.",
              scrollItems: [
                Stack(
                  clipBehavior:Clip.none,
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(20),
                      child: Container(
                        height: 115,
                        width: 200,
                        child: Image.network('https://i.pinimg.com/736x/f0/d8/44/f0d844858b79d20514bab9065f36528f.jpg'),
                      ),
                    ),

                     Positioned(
                      top: 10,
                      left: 10,
                      child:Text(
                        'Expert Advice',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 10,
                          fontWeight: FontWeight.w500
                        ),)),

                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        height: 30,
                        width: 50,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(34, 122, 110, 110).withOpacity(0.5),
                          borderRadius: BorderRadius.circular(7)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Icon(Icons.video_camera_back_sharp,
                            color: Colors.white,
                            size: 15),
                            Text(
                              '3:00',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white
                              ),)
                          ],
                        ),
                      )),

                    Positioned(
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(34, 122, 110, 110).withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20)
                        ),
                        child: Icon(Icons.play_arrow,
                        color: Colors.white,
                        size: 25),
                      )),

                      Positioned(
                      bottom: 5,
                      left: 20,
                      child:Column(
                        children: [
                          Text(
                            'How Personalized Nutrition ',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 255, 255, 255),
                              fontSize: 12 ,
                              fontWeight: FontWeight.w700,
                            ),),
                          Text(
                            'Can Improve Your Health',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 255, 255, 255),
                              fontSize: 12 ,
                              fontWeight: FontWeight.w700,
                            ),),
                        ],
                      )),
                  ],
                ),

                SizedBox(width: 20,),

                                Stack(
                  clipBehavior:Clip.none,
                  alignment: Alignment.center,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(20),
                      child: Container(
                        height: 115,
                        width: 200,
                        child: Image.network('https://i.pinimg.com/736x/a2/46/bd/a246bd355be14e78072b3fcdf6029bde.jpg'),
                      ),
                    ),

                     Positioned(
                      top: 10,
                      left: 10,
                      child:Text(
                        'Patient Story',
                        style: TextStyle(
                          color: const Color.fromARGB(255, 255, 255, 255),
                          fontSize: 10,
                          fontWeight: FontWeight.w500
                        ),)),

                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        height: 30,
                        width: 50,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(34, 122, 110, 110).withOpacity(0.5),
                          borderRadius: BorderRadius.circular(7)
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Icon(Icons.video_camera_back_sharp,
                            color: Colors.white,
                            size: 15),
                            Text(
                              '5:00',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white
                              ),)
                          ],
                        ),
                      )),

                    Positioned(
                      child: Container(
                        height: 40,
                        width: 40,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(34, 122, 110, 110).withOpacity(0.5),
                          borderRadius: BorderRadius.circular(20)
                        ),
                        child: Icon(Icons.play_arrow,
                        color: Colors.white,
                        size: 25),
                      )),

                      Positioned(
                      bottom: 5,
                      left: 30,
                      child:Column(
                        children: [
                          Text(
                            'Findin Balance in Food ',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 255, 255, 255),
                              fontSize: 12 ,
                              fontWeight: FontWeight.w700,
                            ),),
                          Text(
                            'And Nutritional Gain',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 255, 255, 255),
                              fontSize: 12 ,
                              fontWeight: FontWeight.w700,
                            ),),
                        ],
                      )),
                  ],
                ),
              ],
            );
  }
}
import 'package:flutter/material.dart';
import 'package:nutrition_app/screens/home/UI/widgets/expandable_widget.dart';

class ReviewSectionWidget extends StatelessWidget {
  const ReviewSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ExpandableSection(
              title: 'Verified reviews',
              paragraph:'Our team brings together highly qualified dietitians and nutrition experts who combine medical knowledge with practical lifestyle coaching',
              scrollItems: [
                Container(
                  width: 200,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 206, 206, 206).withOpacity(0.5),
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          CircleAvatar(
                            radius: 30,
                          backgroundImage: NetworkImage('https://i.pinimg.com/1200x/a2/2d/76/a22d765595359ce606ccad019714defd.jpg'),
                          
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 40.0),
                          child: Column(
                            children: [
                              Text('Dr.Julian Hosten'),
                              Text(
                                'Primary coach',
                                style: TextStyle(
                                  color: Colors.grey
                                ),)
                            ],
                          ),
                        )
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(width: 20,),
                
                Container(
                  width: 200,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 206, 206, 206).withOpacity(0.5),
                    borderRadius: BorderRadius.circular(20)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CircleAvatar(
                        radius: 30,
                      backgroundImage: NetworkImage('https://i.pinimg.com/1200x/a2/2d/76/a22d765595359ce606ccad019714defd.jpg'),
                      
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 40.0),
                      child: Column(
                        children: [
                          Text('Dr.Julian Hosten'),
                          Text(
                            'Primary coach',
                            style: TextStyle(
                              color: Colors.grey
                            ),)
                        ],
                      ),
                    )
                    ],
                  ),
                )
              ],
            );
  }
}
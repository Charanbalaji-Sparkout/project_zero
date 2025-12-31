import 'package:flutter/material.dart';
import 'package:nutrition_app/screens/home/UI/widgets/rating_widget.dart';

class HomeTopStack extends StatelessWidget {
  const HomeTopStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.6,
          width: double.infinity,
          child: Image.network(
            'https://i.pinimg.com/736x/b5/72/45/b572456473957ddd602cc755cb82c0d1.jpg',
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          bottom: 0, left: 0, right: 0,
          child: Container(
            height: 180,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, const Color.fromARGB(255, 0, 0, 0).withOpacity(0.8)],
              ),
            ),
          ),
        ),
        Positioned(
          right: 150,
          child: CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(
              'https://i.pinimg.com/736x/eb/76/a4/eb76a46ab920d056b02d203ca95e9a22.jpg',
            ),
          ),
        ),
        Positioned(
          right: 105,
          child: CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(
              'https://i.pinimg.com/736x/36/b1/3f/36b13f53eb9c2990b5ee3402fe97094e.jpg',
            ),
          ),
        ),
        Positioned(
          top: 230,
          left: 130,
          child: CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(
              'https://i.pinimg.com/736x/29/44/6f/29446f779978b1af0e06b4d3c4e3c1da.jpg',
            ),
          ),
        ),
        Positioned(
          top: 185,
          left: 130,
          child: CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(
              'https://i.pinimg.com/736x/6a/d8/47/6ad84718c3e235bc7d89cfe48e4b94c3.jpg',
            ),
          ),
        ),
        Positioned(
          bottom: 45,
          left: 15,
          right: 15,
          child: Column(
            children: [
              Text(
                'Nutritional consultation',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Text(
                'Work 1-on-1 with a certified nutritionist who will design a plan that works for your lifestyle and goals.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: const Color.fromARGB(255, 223, 223, 223),
                ),
              ),
              SizedBox(height: 15),
              
              CustomRatingBar(initialRating: 1),
              SizedBox(height: 15),
              Text(
                'See reviews',
                style: TextStyle(
                  fontSize: 14,
                  color: const Color.fromARGB(255, 225, 225, 225),
                  decoration: TextDecoration.underline,
                  decorationColor: const Color.fromARGB(255, 225, 225, 225),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20)
            ),
              child: Container(
                height: 30,
                width: double.infinity,
                color: Colors.white,
              )),
          ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class CustomRatingBar extends StatefulWidget {
  final double initialRating;
  
  const CustomRatingBar({super.key, required this.initialRating});

  @override
  State<CustomRatingBar> createState() => _CustomRatingBarState();
}

class _CustomRatingBarState extends State<CustomRatingBar> {
  late double currentRating;

  @override
  void initState() {
    super.initState();
    currentRating=widget.initialRating;
  }
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        RatingBar.builder(
          initialRating: currentRating,
          minRating: 1,
          direction: Axis.horizontal,
          allowHalfRating: false,
          itemCount: 5,
          itemSize: 20,
          itemPadding: EdgeInsets.symmetric(horizontal: 2),
          itemBuilder: (context, _) => Icon(
            Icons.star,
            color: const Color.fromARGB(255, 255, 162, 12),
          ),
          onRatingUpdate: (rating) {
            setState(() {
              currentRating=rating;
            });
          }, // Optional
        ),
        SizedBox(width: 10,),
        Text(
          'Rated ${currentRating.toStringAsFixed(1)} by 100+ patients',
          style: TextStyle(
            color: const Color.fromARGB(255, 214, 214, 214),
          ),)
      ],
    );
  }
}

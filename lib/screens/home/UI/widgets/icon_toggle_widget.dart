import 'package:flutter/material.dart';

class IconToggleWidget extends StatefulWidget {
  final IconData emptyIcon;
  final IconData filledIcon;
  const IconToggleWidget({super.key, required this.emptyIcon, required this.filledIcon});

  @override
  State<IconToggleWidget> createState() => _IconToggleWidgetState();
}

class _IconToggleWidgetState extends State<IconToggleWidget> {
  bool isFilled=false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        setState(() {
          isFilled=!isFilled;
        });
      },
      child: Icon(
        isFilled? widget.filledIcon:widget.emptyIcon,
        color: isFilled? Color.fromARGB(255, 255, 162, 12):Colors.grey,
      ),
    );
  }
}
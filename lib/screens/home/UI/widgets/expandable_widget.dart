import 'package:flutter/material.dart';

class ExpandableSectionWidget extends StatefulWidget {
  const ExpandableSectionWidget({super.key});

  @override
  _ExpandableSectionState createState() => _ExpandableSectionState();
}

class ExpandableSection extends StatefulWidget {
  final String title;
  final String paragraph;
  final List<Widget> scrollItems;
  
  const ExpandableSection({
    super.key,
    required this.title,
    required this.paragraph,
    required this.scrollItems,
  });

  @override
  State<ExpandableSection> createState() => _ExpandableSectionState();
}

class _ExpandableSectionState extends State<ExpandableSection> {
  bool isExpanded = false;
  
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
                Icon(
                  isExpanded ? Icons.expand_less : Icons.expand_more,
                  color: Colors.grey,
                ),
              ],
            ),
          ),
        ),
        
        AnimatedCrossFade(
          firstChild: SizedBox.shrink(),
          secondChild: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  widget.paragraph,
                  style: TextStyle(fontSize: 14, height: 1.5, color: Colors.black54),
                ),
              ),

              SizedBox(height: 16),

              SizedBox(
                height: 120,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  children: widget.scrollItems,
                ),
              ),

              SizedBox(height: 16),
            ],
          ),
          crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
          duration: Duration(milliseconds: 300),
        ),
      ],
    );
  }
}

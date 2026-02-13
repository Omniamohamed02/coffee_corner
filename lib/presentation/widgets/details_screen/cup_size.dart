
import 'package:flutter/material.dart';

class CupSize extends StatelessWidget {
  const CupSize({
    super.key,
    required this.image,
    required this.sizeLetter,
    required this.height,
    required this.isSelected ,
    required this.onTap,
  });
  final String image;
  final String sizeLetter;
  final double height;
  final bool isSelected;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
       onTap();
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 60,
            alignment: Alignment.bottomCenter,
            child: Image.asset(image, color: isSelected ? Colors.brown[800] : Colors.brown[200], height: height),
          ),
          SizedBox(height: 10),
          Text(
            sizeLetter,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: isSelected ? Colors.brown[800] : Colors.brown[200],
            ),
          ),
        ],
      ),
    );
  }
}


import 'package:flutter/material.dart';

class CooffeeTemp extends StatelessWidget {
  const CooffeeTemp({super.key, required this.temperature, required this.ontap, required this.isSelected});
 final String temperature ;
 final void Function() ontap ;
 final bool isSelected ;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ontap();
      },
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
          color: Colors.white,
        ),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(temperature, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600 ,color: isSelected ? Colors.brown[800] : Colors.brown[300]),),
        ),
      ),
    );
  }
}

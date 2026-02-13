import 'package:coffee_corner/presentation/coffee_details_screen.dart';
import 'package:flutter/material.dart';

class DetailsPhoto extends StatelessWidget {
  const DetailsPhoto({
    super.key,
    required this.widget,
    required bool isHotSelected,
  }) : _isHotSelected = isHotSelected;

  final CoffeeDetailsScreen widget;
  final bool _isHotSelected;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: '${widget.coffee.coffeeName}_image',
      child: Stack(
        alignment: Alignment.center,
        children: [
          ColorFiltered(
            colorFilter: _isHotSelected
                ? const ColorFilter.mode(
                    Colors.transparent,
                    BlendMode.dst,
                  )
                : const ColorFilter.matrix([
                    0.9, 0.05, 0.05, 0, 0,
                    0.05, 0.9, 0.05, 0, 0,
                    0.05, 0.05, 0.9, 0, 0,
                    0, 0, 0, 1, 0,
                  ]),
            child: Image.asset(widget.coffee.coffeeImage),
          ),
          Positioned.fill(
            child: AnimatedOpacity(
              opacity: _isHotSelected ? 0.0 : 1.0,
              duration: Duration(milliseconds: 250),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.45),
                      Colors.white.withOpacity(0.05),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
                                );
  }
}
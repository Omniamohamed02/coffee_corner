import 'package:coffee_corner/coffee_model/coffee_model.dart';
import 'package:coffee_corner/presentation/coffee_home_screen.dart';
import 'package:flutter/material.dart';

class CoffeeOnboardingScreen extends StatelessWidget {
  const CoffeeOnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.of(context).size;
    return  Scaffold(
      body: GestureDetector(

        onTap: () {
          
            Navigator.of(context).push(
              PageRouteBuilder(
                transitionDuration: Duration(milliseconds: 650),
                pageBuilder: (context, animation, _) {
                  return FadeTransition(
                    opacity: animation,
                    child: const CoffeeHomeScreen(),
                  );
                },
              ),
            );
          
        },
        child: Stack(
          children: [
            SizedBox.expand(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.brown,
                      Colors.white
                    ])
                )),
            ),
            Positioned(
              left: 0,
              right: 0,
              top: 15,
              height: size.height*0.4,
              child: Hero(
                tag: coffee[6].coffeeName,
                child: Image.asset(coffee[6].coffeeImage ,
                fit: BoxFit.fitHeight,))),
                Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: size.height*0.7,
              child: Hero(
                tag: coffee[7].coffeeName,
                child: Image.asset(coffee[7].coffeeImage ,
                fit: BoxFit.cover,))),
                Positioned(
              left: 0,
              right: 0,
              bottom: -size.height*0.8,
              height: size.height,
              child: Hero(
                tag: coffee[8].coffeeName,
                child: Image.asset(coffee[8].coffeeImage ,
                fit: BoxFit.cover,))),
                Positioned(
              left: 0,
              right: 0,
              bottom: size.height*0.25,
              height: 140,
              child: Image.asset('assets/icons/logo.png'))
          ],
        ),
      ),
    );
  }
}
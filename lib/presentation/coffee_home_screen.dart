import 'package:coffee_corner/coffee_model/coffee_model.dart';
import 'package:coffee_corner/presentation/coffee_details_screen.dart';
import 'package:flutter/material.dart';

class CoffeeHomeScreen extends StatefulWidget {
  const CoffeeHomeScreen({super.key});
 
  @override
  State<CoffeeHomeScreen> createState() => _CoffeeHomeScreenState();
}
final initialPage=8.0;
class _CoffeeHomeScreenState extends State<CoffeeHomeScreen> {
  final PageController coffeeController = PageController(
    viewportFraction: 0.35,
    initialPage: initialPage.toInt()
  );
  final PageController textController= PageController(initialPage: initialPage.toInt());
  double currentPage = initialPage;
  double textPage=initialPage;
  void _coffeeListener() {
    if (!mounted) return;
    setState(() {
      currentPage = coffeeController.page ?? currentPage;
    });
  }
  void _textListener(){
    setState(() {
      textPage=currentPage;
    });
  }

  @override
  void initState() {
    super.initState();
    coffeeController.addListener(_coffeeListener);
    textController.addListener(_textListener);
  }

  @override
  void dispose() {
    coffeeController.removeListener(_coffeeListener);
    textController.removeListener(_textListener);
    textController.dispose();
    coffeeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final safeIndex = currentPage.round().clamp(0, coffee.length - 1);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned(
            right: 20,
            bottom: size.height * 0.22,
            height: size.height * 0.3,
            left: 20,
            child: DecoratedBox(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(
                  color: Colors.brown,
                  blurRadius: 90,
                  offset: Offset.zero,
                  spreadRadius: 45,
                  )],
              ),
            ),
          ),
          Transform.scale(
            scale: 1.6,
            alignment: Alignment.bottomCenter,
            child: PageView.builder(
              onPageChanged: (value) {
                if(value<coffee.length){
                  textController.animateToPage(value, duration: Duration(milliseconds: 300), curve: Curves.easeOut);
                }
              },
              scrollDirection: Axis.vertical,
              controller: coffeeController,
              itemCount: coffee.length + 1,
              itemBuilder: (context, index) {
                if(index==0){
                  return SizedBox.shrink();
                }
                final coffees=coffee[index-1];
                final result = currentPage - index + 1;
                final value = -0.4 * result + 1;
                final opacity = value.clamp(0.0, 1.0);
                
                return GestureDetector(
                  onTap: () {
                     Navigator.of(context).push(
              PageRouteBuilder(
                transitionDuration: Duration(milliseconds: 600),
                pageBuilder: (context, animation, _) {
                  return FadeTransition(
                    opacity: animation,
                    child:  CoffeeDetailsScreen(coffee: coffee[index-1]),
                  );
                },
              ),
            );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20 ,left: 10,right: 10),
                    child: Transform(
                      alignment: Alignment.bottomCenter,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.001)
                        ..translate(0.0, size.height / 2.6 * (1 - value).abs())
                        ..scale(value),
                      child: Opacity(
                        opacity: opacity,
                        child: Hero(
                          tag: '${coffees.coffeeName}_image',
                          child: Image.asset(coffees.coffeeImage,fit: BoxFit.contain,)),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            top:50,
            height: 100,
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller:textController ,
                    itemCount: coffee.length+1,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context,index){
                      return Material(
                        color: Colors.transparent,
                        child: Text(coffee[safeIndex].coffeeName,style: TextStyle(
                          fontSize: 22,fontWeight: FontWeight.w700,
                          color:Colors.black,                  
                        ),textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 2,),
                      );
                    })),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 300),
                  child: Text('USD ${coffee[safeIndex].coffeePrice.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 18 ,fontWeight: FontWeight.w600),
                  key: Key(coffee[safeIndex].coffeeName),
                  ),
                  )

              ],
            ))
        ],
      ),
    );
  }
}

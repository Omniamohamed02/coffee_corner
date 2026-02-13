// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:coffee_corner/presentation/widgets/details_screen/add_icon.dart';
import 'package:coffee_corner/presentation/widgets/details_screen/coffee_temp.dart';
import 'package:coffee_corner/presentation/widgets/details_screen/cup_size.dart';
import 'package:coffee_corner/presentation/widgets/details_screen/datails_photo.dart';
import 'package:coffee_corner/presentation/widgets/details_screen/details_price.dart';
import 'package:flutter/material.dart';

import 'package:coffee_corner/coffee_model/coffee_model.dart';


class CoffeeDetailsScreen extends StatefulWidget {
 const CoffeeDetailsScreen({super.key, required this.coffee});
  final CoffeeModel coffee;

  @override
  State<CoffeeDetailsScreen> createState() => _CoffeeDetailsScreenState();
}

class _CoffeeDetailsScreenState extends State<CoffeeDetailsScreen> {
CupSizeOption _selectedSize =CupSizeOption.M;
double get _coffeeScale{
  switch (_selectedSize) {
    case CupSizeOption.S:
      return 0.8;
    case CupSizeOption.M:
      return 1.0;
    case CupSizeOption.L:
      return 1.2;
  }
}
bool _isHotSelected = true ;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: BackButton(),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: size.width * 0.2),
                      child: Text(
                        widget.coffee.coffeeName,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700,color:Colors.black,),
                      ),
                    ),
                    SizedBox(height: size.height * 0.10),
                    SizedBox(
                      height: size.height * 0.4,
                      child: AnimatedScale(
                        scale: _coffeeScale,
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Positioned.fill(
                              child: DetailsPhoto(widget: widget, isHotSelected: _isHotSelected)),
                            Positioned(
                              right: size.width * 0.15,
                              top: -25,
                              child: AddIcon(onTap: (){})
                            ),
                            Positioned(
                              bottom: 0,
                              left: size.width * 0.15,
                              child: DetailsPrice(coffee: widget.coffee)
                            ),
                                  
                            Positioned(
                              bottom: 0,
                              height: 100,
                              right: size.width * 0.05,
                              child: Opacity(
                                opacity: _isHotSelected ? 0.0 : 0.7,
                                child: Image.asset('assets/icons/ice.png')))
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 30),
                      child: cupSizeRow()
                    ),
                  ],
                ),
              ),
            ),
            tempRow()
          ],
        ),
      ),
    );
  }

  Row tempRow() {
    return Row(
            children: [
              Expanded(
                child: CooffeeTemp(temperature: "Hot | Warm", ontap: () {
                  setState(() {
                    _isHotSelected = true ;
                  });
                  }, isSelected: _isHotSelected,),
              ),
              Expanded(
                child: CooffeeTemp(temperature: "Cold | Iced", ontap: () { 
                  setState(() {
                    _isHotSelected = false ;
                  });
                 }, isSelected: !_isHotSelected,),
              ),
            ],
          );
  }
  Row cupSizeRow(){
    return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          CupSize(
                            image: 'assets/icons/taza_s.png',
                            sizeLetter: 'S',
                            height: 20, 
                            isSelected: _selectedSize==CupSizeOption.S, onTap: () { 
                              setState(() {
                                _selectedSize = CupSizeOption.S;
                              });
                             },
                          ),
                          CupSize(
                            image: 'assets/icons/taza_m.png',
                            sizeLetter: 'M',
                            height: 30, isSelected: _selectedSize==CupSizeOption.M, onTap: () { 
                              setState(() {
                                _selectedSize = CupSizeOption.M;
                              });
                             },
                          ),
                          CupSize(
                            image: 'assets/icons/taza_l.png',
                            sizeLetter: 'L',
                            height: 40, isSelected: _selectedSize==CupSizeOption.L, onTap: () { 
                              setState(() {
                                _selectedSize = CupSizeOption.L;
                              });
                             },
                          ),
                        ],
                      );
  }
}
 enum CupSizeOption { S, M, L }



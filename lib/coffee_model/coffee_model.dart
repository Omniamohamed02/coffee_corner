class CoffeeModel {
  final String coffeeName;
  final  String coffeeImage;
  final double coffeePrice;

  CoffeeModel({required this.coffeeName,required this.coffeeImage,required this.coffeePrice});
}
final List <String>coffeeNames =['Caramel Macchiato',
 'Caramel Cold Drink',
 'Iced Coffe Mocha ',
 'Caramelized Pecan Latte',
 'Toffee Nut Latte',
  'Capuchino'
, 'Toffee Nut Iced Latte'
,'Americano'
,'Vietnamese-Style Iced Coffee'
,'Black Tea Latte'
,'Classic Irish Coffee'
,'Toffee Nut Crunch Latte'
];
final List<CoffeeModel> coffee=List.generate(coffeeNames.length,(index){
return CoffeeModel(
  coffeeName: coffeeNames[index], 
  coffeeImage: 'assets/images/${index+1}.png',
   coffeePrice:0.5*(index+1) );
});
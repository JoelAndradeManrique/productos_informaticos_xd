import 'package:donut_app_8sc/utils/pizza_tile.dart';
import 'package:flutter/material.dart';

class PizzaTab extends StatelessWidget {
  PizzaTab({super.key});
  //list of donuts
  final List pizzaOnSale = [
    //donutflavor
    [
      'carne de res',
      '100.00',
      Colors.red,
      'lib/images/pizza1.png',
      'Starbucks',
    ],
    [
      'carne de pollo',
      '89.00',
      Colors.redAccent,
      'lib/images/pizza2.png',
      'Dunkin Donuts',
    ],
    [
      'carne de puerco',
      '100.00',
      Colors.brown,
      'lib/images/pizza3.png',
      'KrispyKreme',
    ],
    [
      'carne vegetariana',
      '140.00',
      Colors.lightGreen,
      'lib/images/pizza4.png',
      'Italian coffe',
    ],
  ];
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //numero de columnas
        crossAxisCount: 2,
        childAspectRatio: 1 / 1.6,
      ),
      itemCount: pizzaOnSale.length,
      //lo que se va a construir en cada celda
      itemBuilder: (context, index) {
        return pizzaTile(
          pizzatype: pizzaOnSale[index][0],
          pizzaPrice: pizzaOnSale[index][1],
          pizzaColor: pizzaOnSale[index][2],
          pizzaImagePath: pizzaOnSale[index][3],
          pizzaProvider: pizzaOnSale[index][4],
        );
      },
    );
  }
}

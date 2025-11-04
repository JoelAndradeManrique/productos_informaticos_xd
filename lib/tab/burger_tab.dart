import 'package:donut_app_8sc/utils/burger_tile.dart';
import 'package:flutter/material.dart';

class BurgerTab extends StatelessWidget {
  BurgerTab({super.key});
  //list of donuts
  final List burgerOnSale = [
    //donutflavor
    [
      'carne de res',
      '100.00',
      Colors.red,
      'lib/images/hamburguesa1.png',
      'Starbucks',
    ],
    [
      'carne de pollo',
      '89.00',
      Colors.teal,
      'lib/images/hamburguesa2.jpg',
      'Dunkin Donuts',
    ],
    [
      'carne de puerco',
      '100.00',
      Colors.brown,
      'lib/images/hamburguesa3.jpg',
      'KrispyKreme',
    ],
    [
      'carne vegetariana',
      '140.00',
      Colors.lightGreen,
      'lib/images/hamburguesa4.jpg',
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
      itemCount: burgerOnSale.length,
      //lo que se va a construir en cada celda
      itemBuilder: (context, index) {
        return BurgerTile(
          burgerFlavor: burgerOnSale[index][0],
          burgerPrice: burgerOnSale[index][1],
          burgerColor: burgerOnSale[index][2],
          burgerImagePath: burgerOnSale[index][3],
          burgerProvider: burgerOnSale[index][4],
        );
      },
    );
  }
}

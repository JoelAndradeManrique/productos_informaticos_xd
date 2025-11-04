import 'package:donut_app_8sc/utils/pancakes_tile.dart';
import 'package:flutter/material.dart';

class PancakesTab extends StatelessWidget {
  PancakesTab({super.key});
  //list of donuts
  final List pancakesOnSale = [
    //donutflavor
    [
      'carne de res',
      '100.00',
      Colors.red,
      'lib/images/pancake1.png',
      'Starbucks',
    ],
    [
      'carne de pollo',
      '89.00',
      Colors.redAccent,
      'lib/images/pancake2.png',
      'Dunkin Donuts',
    ],
    [
      'carne de puerco',
      '100.00',
      Colors.brown,
      'lib/images/pancake3.png',
      'KrispyKreme',
    ],
    [
      'carne vegetariana',
      '140.00',
      Colors.lightGreen,
      'lib/images/pancake4.png',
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
      itemCount: pancakesOnSale.length,
      //lo que se va a construir en cada celda
      itemBuilder: (context, index) {
        return PancakesTile(
          pancakeFlavor: pancakesOnSale[index][0],
          pancakePrice: pancakesOnSale[index][1],
          pancakeColor: pancakesOnSale[index][2],
          pancakeImagePath: pancakesOnSale[index][3],
          pancakeProvider: pancakesOnSale[index][4],
        );
      },
    );
  }
}

import 'package:donut_app_8sc/utils/smoothies_tile.dart';
import 'package:flutter/material.dart';

class SmoothiesTab extends StatelessWidget {
  SmoothiesTab({super.key});
  //list of donuts
  final List smoothiOnSale = [
    //donutflavor
    [
      'carne de res',
      '100.00',
      Colors.red,
      'lib/images/smoothie2.png',
      'Starbucks',
    ],
    [
      'carne de pollo',
      '89.00',
      Colors.redAccent,
      'lib/images/smoothie3.png',
      'Dunkin Donuts',
    ],
    [
      'carne de puerco',
      '100.00',
      Colors.brown,
      'lib/images/smoothie4.png',
      'KrispyKreme',
    ],
    [
      'carne vegetariana',
      '140.00',
      Colors.lightGreen,
      'lib/images/smoothie1.png',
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
      itemCount: smoothiOnSale.length,
      //lo que se va a construir en cada celda
      itemBuilder: (context, index) {
        return SmoothiTile(
          smoothiFlavor: smoothiOnSale[index][0],
          smoothiPrice: smoothiOnSale[index][1],
          smoothiName: smoothiOnSale[index][2],
          smoothiImagePath: smoothiOnSale[index][3],
          smoothiProvider: smoothiOnSale[index][4],
        );
      },
    );
  }
}

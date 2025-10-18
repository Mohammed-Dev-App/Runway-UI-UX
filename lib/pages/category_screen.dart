import 'package:flutter/material.dart';

import 'package:ux/widgets/cards.dart';
import 'package:ux/widgets/category_filter.dart';
import 'package:ux/widgets/custom_appbar.dart';

class CategoryScreen extends StatelessWidget {
  final String title;
  const CategoryScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    CustomAppbar appBar = CustomAppbar(
      title: title,
      prefix: 'assets/svgs/arrow-left.svg',
      suffix: 'assets/svgs/cart.svg',
    );

    List<String> imagePath = [
      'assets/images/models/model1.png',
      'assets/images/models/model2.png',
      'assets/images/models/model3.png',
      'assets/images/models/model4.png',
    ];
    List<String> name = [
      'Top man black',
      'Deep gray essential ',
      'Gray coat and white T-sh..',
      "Lightweight Men's Puffer Jacket",
    ];
    List<double> price = [20, 30, 30, 28];
    return Scaffold(
      appBar: appBar,
      body: Column(
        children: [
          Divider(thickness: 1, color: Color.fromRGBO(236, 236, 236, 1)),
          CategoryFilter(),
          Divider(thickness: 1, color: Color.fromRGBO(236, 236, 236, 1)),
          Expanded(
            child: Cards(
              imagePath: imagePath,
              title: name,
              price: price,
              appBar: appBar,
            ),
          ),
        ],
      ),
    );
  }
}

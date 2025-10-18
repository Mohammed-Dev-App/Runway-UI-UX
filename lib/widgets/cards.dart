import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:ux/pages/product_details.dart';
import 'package:ux/widgets/custom_appbar.dart';

class Cards extends StatelessWidget {
  final List<String> imagePath;
  final List<String> title;
  final List<double> price;
  final CustomAppbar appBar;
  const Cards({
    super.key,
    required this.imagePath,
    required this.title,
    required this.price,
    required this.appBar,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: imagePath.length,
      padding: EdgeInsets.symmetric(horizontal: 10),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        // mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1 / 1.8,
      ),
      itemBuilder: (contex, index) {
        return GestureDetector(
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => ProductDetails(
                        appBar: appBar,
                        imagePath: imagePath[index],
                        title: title[index],
                        price: price[index],
                      ),
                ),
              ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: 200,
                  height: 255,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(236, 236, 236, 1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Stack(
                      children: [
                        Image.asset(imagePath[index], width: 134, height: 244),
                        Positioned(
                          bottom: 0,
                          left: 10,
                          right: 10,
                          child: Image.asset('assets/images/shadow.png'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Gap(10),
              Text(
                title[index],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              Gap(10),
              Row(
                children: [
                  Text(
                    '\$${price[index]}',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Spacer(),
                  Icon(Icons.favorite_outline),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

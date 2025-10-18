import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:ux/widgets/category_filter.dart';
import 'package:ux/widgets/custom_appbar.dart';

class ProductDetails extends StatefulWidget {
  final CustomAppbar appBar;
  final String imagePath;
  final String title;
  final double price;
  const ProductDetails({
    super.key,
    required this.appBar,
    required this.imagePath,
    required this.title,
    required this.price,
  });

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showBottomSheet();
    });
    super.initState();
  }

  void _showBottomSheet() {
    showModalBottomSheet(
      context: context,
      barrierColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return BottomSheet(widget: widget);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: widget.appBar,

      body: SingleChildScrollView(
        child: Column(
          children: [
            Divider(thickness: 1, color: Color.fromRGBO(236, 236, 236, 1)),

            CategoryFilter(),
            Divider(thickness: 1, color: Color.fromRGBO(236, 236, 236, 1)),

            Stack(
              children: [
                Image.asset(
                  widget.imagePath,
                  width: MediaQuery.of(context).size.width * 0.60,
                  height: MediaQuery.of(context).size.height * 0.65,
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Image.asset('assets/images/shadow.png'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BottomSheet extends StatelessWidget {
  const BottomSheet({super.key, required this.widget});

  final ProductDetails widget;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.17,
      minChildSize: 0.17,
      maxChildSize: 0.75,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          height: 134,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            child: ListView(
              controller: scrollController,
              children: [
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    height: 6,
                    width: 42,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: Color.fromRGBO(217, 217, 217, 1),
                    ),
                  ),
                ),
                Gap(10),
                Text(
                  widget.title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Gap(20),
                Row(
                  children: [
                    Text(
                      '\$${widget.price}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.favorite_outline),
                    Gap(10),
                    Text(
                      '450',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Gap(20),
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      width: 0.8,
                      color: Color.fromRGBO(217, 217, 217, 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'Select color',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(10),
                      SvgPicture.asset('assets/svgs/select.svg'),
                      Spacer(),
                      Container(
                        width: 1,
                        height: 31,
                        color: Color.fromRGBO(217, 217, 217, 1),
                      ),
                      Spacer(),
                      Text(
                        'Select Size',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Gap(10),
                      SvgPicture.asset('assets/svgs/select.svg'),
                    ],
                  ),
                ),

                Gap(10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5),
                    ),
                    backgroundColor: Color.fromRGBO(24, 24, 24, 1),
                    fixedSize: Size(MediaQuery.of(context).size.width, 55),
                  ),
                  onPressed: () {},
                  child: Text(
                    'ADD TO BAG',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

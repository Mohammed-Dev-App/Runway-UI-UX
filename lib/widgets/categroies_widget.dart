import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:ux/pages/category_screen.dart';

class CategroiesWidget extends StatelessWidget {
  final List<String> path;
  final List<String> name;
  const CategroiesWidget({super.key, required this.path, required this.name});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: path.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CategoryScreen(title: name[index]),
                ),
              ),
          child: Column(
            children: [
              Image.asset(path[index], width: 75),
              Gap(10),
              Text(
                name[index],
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        );
      },
      separatorBuilder: (context, index) => Gap(10),
    );
  }
}

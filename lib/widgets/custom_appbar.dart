import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final String prefix;
  final String suffix;

  const CustomAppbar({
    super.key,
    required this.title,
    required this.prefix,
    required this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      toolbarHeight: preferredSize.height,
      actionsPadding: EdgeInsets.symmetric(horizontal: 20),
      scrolledUnderElevation: 0,
      leading: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Row(
          children: [SizedBox(width: 20), SvgPicture.asset(prefix, width: 24)],
        ),
      ),

      title: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
      centerTitle: true,
      actions: [SvgPicture.asset(suffix, width: 18)],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}

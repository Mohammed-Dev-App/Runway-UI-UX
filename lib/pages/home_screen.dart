import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:ux/widgets/categroies_widget.dart';
import 'package:ux/widgets/custom_appbar.dart';
import 'package:video_player/video_player.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late VideoPlayerController _videoPlayerController;
  @override
  void initState() {
    _videoPlayerController =
        VideoPlayerController.asset('assets/video/video.mp4')
          ..initialize().then((_) {
            setState(() {
              _videoPlayerController.play();
            });
          })
          ..setLooping(true);
    super.initState();
  }

  List<String> categoryPath = [
    'assets/images/category/Women.png',
    'assets/images/category/Men.png',
    'assets/images/category/Kids.png',
    'assets/images/category/Deals.png',
    'assets/images/category/Health.png',
  ];
  List<String> categoryName = ['Women', 'Men', 'Kids', 'Deals', 'Health'];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: 'Runway',
        prefix: 'assets/svgs/menu.svg',
        suffix: 'assets/svgs/notification.svg',
      ),

      body: Stack(
        children: [
          SizedBox(
            height: MediaQuery.of(context).size.height,
            width: double.infinity,
            child: AspectRatio(
              aspectRatio: _videoPlayerController.value.aspectRatio,
              child: VideoPlayer(_videoPlayerController),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              width: double.infinity,

              height: MediaQuery.of(context).size.height * 0.25,
              decoration: BoxDecoration(color: Colors.white),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Gap(10),
                    Text(
                      'Categories',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Expanded(
                      child: CategroiesWidget(
                        path: categoryPath,
                        name: categoryName,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: null,
    );
  }
}

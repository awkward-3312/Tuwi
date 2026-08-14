// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:sociogram/config/app_color.dart';
import 'package:story_view/story_view.dart';

class StoryViewScreen extends StatefulWidget {
  const StoryViewScreen({super.key});

  @override
  State<StoryViewScreen> createState() => _StoryViewScreenState();
}

class _StoryViewScreenState extends State<StoryViewScreen> {
  final storyController = StoryController();

  @override
  void dispose() {
    storyController.dispose();
    super.dispose();
  }

  List img = [
    'assets/hearts.png',
    'assets/send.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            StoryView(
              indicatorForegroundColor: AppColor.purple,
              storyItems: [
                StoryItem.inlineProviderImage(
                    const AssetImage("assets/storyphoto.png")),
                StoryItem.inlineProviderImage(
                    const AssetImage("assets/storyphoto2.png")),
                StoryItem.text(
                  title:
                      "I guess you'd love to see more of our food. That's great.",
                  backgroundColor: Colors.blue,
                ),
              ],
              onStoryShow: (s, index) {
                print("Showing a story");
              },
              // onStoryShow: (s) {
              //   // print("Showing a story");
              // },
              onComplete: () {
                print("Completed a cycle");
              },
              onVerticalSwipeComplete: (direction) {
                if (direction == Direction.down) {
                  Navigator.pop(context);
                }
              },
              progressPosition: ProgressPosition.top,
              repeat: false,
              controller: storyController,
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: ListTile(
                leading: SizedBox(
                  height: 56,
                  width: 56,
                  child: Container(
                    decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: AssetImage('assets/05.png'),
                      ),
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                ),
                title: const Text(
                  'Alon musk',
                  style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontFamily: 'Urbanist-semibold'),
                ),
                subtitle: const Text(
                  '3 Minutes Ago',
                  style: TextStyle(
                      fontSize: 12,
                      color: Color(0xffE2E8F0),
                      fontFamily: 'Urbanist-medium'),
                ),
                trailing: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                    )),
              ),
            ),
            Positioned(
              left: 60,
              bottom: 40,
              child: Image.asset('assets/03.png', height: 32, width: 32),
            ),
            Positioned(
              left: 40,
              bottom: 40,
              child: Image.asset('assets/02.png', height: 32, width: 32),
            ),
            Positioned(
              left: 20,
              bottom: 40,
              child: Image.asset('assets/01.png', height: 32, width: 32),
            ),
            const Positioned(
              left: 25,
              bottom: 20,
              child: Row(
                children: [
                  Text(
                    'Views Story',
                    style: TextStyle(
                        fontFamily: 'Urbanist-medium',
                        fontWeight: FontWeight.w500,
                        fontSize: 12,
                        color: Colors.white),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 20,
              bottom: 20,
              child: Row(
                children: [
                  Column(
                    children: [
                      Image.asset(
                        img[0],
                        height: 24,
                        width: 24,
                        color: Colors.white,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text(
                        'Like',
                        style: TextStyle(
                            fontFamily: 'Urbanist-semibold',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Column(
                    children: [
                      Image.asset(
                        img[1],
                        height: 24,
                        width: 24,
                        color: Colors.white,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text(
                        'Share',
                        style: TextStyle(
                            fontFamily: 'Urbanist-semibold',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  const Column(
                    children: [
                      Icon(
                        Icons.more_vert,
                        color: Colors.white,
                        size: 24,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Text(
                        'More',
                        style: TextStyle(
                            fontFamily: 'Urbanist-semibold',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
          ],
        ),
      ),
    );
  }
}

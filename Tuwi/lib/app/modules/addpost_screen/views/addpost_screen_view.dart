import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sociogram/app/modules/addpost_screen/controllers/addpost_screen_controller.dart';
import 'package:sociogram/app/modules/editpictre_screen/controllers/editpictre_screen_controller.dart';
import 'package:sociogram/app/modules/postdetail_screen/postdetail_screen_view.dart';
import 'package:sociogram/config/app_color.dart';

List<String> list = <String>['All Images', 'Videos', 'Snapchat', 'Facebook'];
// ignore: must_be_immutable
class AddpostScreenView extends GetView<EditpictreScreenController> {
  AddpostScreenView({Key? key}) : super(key: key);
  AddpostScreenController addpostScreenController = Get.put(AddpostScreenController());


  @override
  Widget build(BuildContext context) {
    List text = [
      'Posting',
      'Story',
      'Reel',
      'Live',
    ];

    List img = [
      'assets/Images 09.png',
      'assets/Images 06.png',
      'assets/Images 03.png',
      'assets/Images 08.png',
      'assets/Images 05.png',
      'assets/Images 02.png',
      'assets/Images 07.png',
      'assets/Images 04.png',
      'assets/Images 01.png',
    ];

    List img1 = [
      'assets/flash.png',
      'assets/colorfilter.png',
      'assets/grid5.png',
      'assets/arrowdown.png',
    ];

    List img2 = [
      'assets/textalign.png',
      'assets/calendar1.png',
      'assets/fluent_eye.png',
    ];

    return Scaffold(
      resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: InkWell(onTap: () => Navigator.pop(context),child: const Icon(Icons.close, color: Colors.black,)),
          centerTitle: true,
          title: GetBuilder<AddpostScreenController>(
            builder: (context) {
              return GestureDetector(
                  onTap: () {},
                  child: addpostScreenController.selected.value == 0 ? const Text('New Post', style: TextStyle(fontSize: 18, color: Color(0xff0F172A), fontFamily: 'Urbanist-semibold')) : addpostScreenController.selected.value == 1 ? const Text('New Story', style: TextStyle(fontSize: 18, color: Color(0xff0F172A), fontFamily: 'Urbanist-semibold')) : addpostScreenController.selected.value == 2 ? const Text('New Reels', style: TextStyle(fontSize: 18, color: Color(0xff0F172A), fontFamily: 'Urbanist-semibold')) : const Text('New Live', style: TextStyle(fontSize: 18, color: Color(0xff0F172A), fontFamily: 'Urbanist-semibold')));
            },
          ),
          actions: [
            GetBuilder<AddpostScreenController>(
              builder: (context) {
                return GestureDetector(
                    onTap: () {},
                    child: addpostScreenController.selected.value == 0 ? SizedBox(
                            height: 24,
                            width: 24,
                            child: InkWell(onTap: () {
                              Navigator.push(Get.context!, MaterialPageRoute(builder: (context) => const PostdetailScreenView()));
                            },child: Image.asset('assets/arrow-right.png', color: AppColor.purple,)),) : const Icon(Icons.settings, color: Colors.black,));
              },
            ),
            const SizedBox(width: 15,),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(bottom: 10, top: 10),
          child: BottomAppBar(
            elevation: 0,
            child: GetBuilder<AddpostScreenController>(
              builder: (controller) => SizedBox(
                height: 44,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        addpostScreenController.selected.value = index;
                        addpostScreenController.changecatwise(index: index);
                      },
                      child: Obx(
                        () => Container(
                          height: 44,
                          width: 123,
                          margin: const EdgeInsets.symmetric(horizontal: 10),
                          decoration: BoxDecoration(
                            color: addpostScreenController.selected.value == index ? Colors.teal : Colors.white,
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(color: addpostScreenController.selectindex.contains(index) ? Colors.white : const Color(0xffE2E8F0)),
                          ),
                          child: Center(
                            child: Text(text[index],
                                style: TextStyle(
                                    fontSize: 14,
                                    color: addpostScreenController.selected.value == index ? Colors.white : const Color(0xff3BBAA6), fontFamily: 'Urbanist-bold')),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
        body: GetBuilder<AddpostScreenController>(
          builder: (controller) {
            if (kDebugMode) {
              print(addpostScreenController.currentindex.toString());
            }
            if (addpostScreenController.currentindex == 0) {
              return Stack(
                children: [
                  Image.asset('assets/newpost.png'),
                  Padding(
                    padding: const EdgeInsets.only(top: 300),
                    child: Container(
                      decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                      child: ListView(
                        children: [
                          Row(
                            children: [
                              const SizedBox(width: 20,),
                              Obx(() => DropdownButton<String>(
                                items: list.map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                                value: addpostScreenController.dropdownValue.value !=""?addpostScreenController. dropdownValue.value:list.first,
                                icon: const Icon(Icons.keyboard_arrow_down),
                                style: const TextStyle(fontSize: 16, color: Color(0xff0F172A), fontFamily: 'Urbanist-semibold'),
                                onChanged: (value) {
                                  addpostScreenController.dropdownValue.value = value!;
                                },
                              ),),

                              const Expanded(child: SizedBox(width: 160,)),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: FloatingActionButton(
                                  backgroundColor:
                                      const Color(0xff3BBAA6),
                                  onPressed: () {},
                                  child: SizedBox(
                                      // height: 20,
                                      width: 20,
                                      child: Image.asset('assets/copy-success.png')),
                                ),
                              ),
                              FloatingActionButton(
                                heroTag: null,
                                backgroundColor: const Color(0xff3BBAA6),
                                onPressed: () {
                                  addpostScreenController.getImage();
                                },
                                child: SizedBox(
                                    // height: 20,
                                    width: 20,
                                    child: Image.asset('assets/camera.png')),
                              ),
                              const SizedBox(width: 10,),
                            ],
                          ),
                          const Divider(
                            height: 10,
                            thickness: 2,
                            endIndent: 0,
                            color: Color(0xffE2E8F0),
                          ),
                          const SizedBox(height: 10,),
                          SizedBox(
                            height: Get.size.height * 0.45,
                            width: Get.size.width,
                            child: GridView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              scrollDirection: Axis.vertical,
                              shrinkWrap: true,
                              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisExtent: 100, mainAxisSpacing: 10),
                              itemCount: img.length,
                              padding: EdgeInsets.zero,
                              itemBuilder: (context, index) {
                                return Container(
                                  height: 100,
                                  width: 101,
                                  alignment: Alignment.center,
                                  child: Image.asset(img[index], fit: BoxFit.cover, height: 100,width: 101,),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            } else {
              return addpostScreenController.currentindex == 1 ? Obx(
                        () => Stack(
                          children: [
                            SizedBox(
                              height: Get.size.height,
                                width: Get.size.width,
                                child: Image.asset('assets/story0.1.png',fit: BoxFit.fill,)),
                            SizedBox(
                              height: Get.size.height,
                              width: Get.size.width,
                              child:
                                  addpostScreenController.imagePath.isNotEmpty
                                      ? Image.file(File(addpostScreenController
                                          .imagePath
                                          .toString()))
                                      : const SizedBox(),
                            ),
                            const SizedBox(height: 160),
                            Column(
                              children: [
                                const SizedBox(height: 200),
                                ListView.builder(
                                  scrollDirection: Axis.vertical,
                                  shrinkWrap: true,
                                  itemCount: img1.length,
                                  itemBuilder: (context, index) {
                                    return ListTile(
                                      trailing: Container(
                                        height: 48,
                                        width: 48,
                                        decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(50),
                                            color: Colors.black.withOpacity(0.25)),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              SizedBox(height: 24,width: 24,child: Image.asset(img1[index])),
                                            ],
                                          )
                                      ),
                                    );
                                  },
                                ),
                                const Expanded(child: SizedBox(height: 130)),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    SizedBox(
                                        height: 34,
                                        width: 34,
                                        child:
                                        Image.asset('assets/gallarry.png')),
                                    const SizedBox(width: 20),
                                    InkWell(
                                      onTap: () {
                                        addpostScreenController.getImage();
                                      },
                                      child: SizedBox(
                                          height: 64,
                                          width: 64,
                                          child: Image.asset('assets/Shutter.png')),
                                    ),
                                    const SizedBox(width: 20),
                                    SizedBox(
                                        height: 34,
                                        width: 34,
                                        child: Image.asset('assets/roatact.png')),
                                  ],
                                ),
                                const Expanded(child: SizedBox(height: 30)),
                              ],
                            ),
                          ],
                        ),
                      ) : addpostScreenController.currentindex == 2 ? Obx(
                            () => Stack(
                              children: [
                                SizedBox(
                                    height: Get.size.height,
                                    width: Get.size.width,
                                    child: Image.asset('assets/story0.2.png',fit: BoxFit.fill,)),
                                SizedBox(
                                  height: Get.size.height,
                                  width: Get.size.width,
                                  child: addpostScreenController
                                          .imagePath.isNotEmpty
                                      ? Image.file(File(addpostScreenController
                                          .imagePath
                                          .toString()))
                                      : const SizedBox(),
                                ),
                                Column(
                                  children: [
                                    const SizedBox(height: 20),
                                    Container(
                                      height: 42,
                                      width: 126,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(100),
                                        color: Colors.black.withOpacity(0.25),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            height: 18,
                                            width: 18,
                                            child: Image.asset('assets/music.png'),
                                          ),
                                          const SizedBox(width: 10),
                                          const Text('Add Sound', style: TextStyle(fontSize: 14, color: Colors.white),),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 100),
                                    ListView.builder(
                                      scrollDirection: Axis.vertical,
                                      shrinkWrap: true,
                                      itemCount: img1.length,
                                      itemBuilder: (context, index) {
                                        return ListTile(
                                          trailing: Container(
                                              height: 48,
                                              width: 48,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius.circular(50),
                                                  color: Colors.black.withOpacity(0.25)),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  SizedBox(height: 24,width: 24,child: Image.asset(img1[index])),
                                                ],
                                              )
                                          ),
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 80),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                            height: 34,
                                            width: 34,
                                            child: Image.asset('assets/gallarry.png')),
                                        const SizedBox(width: 20),
                                        InkWell(
                                          onTap: () {
                                            addpostScreenController.getImage();
                                          },
                                          child: SizedBox(
                                              height: 64,
                                              width: 64,
                                              child: Image.asset(
                                                  'assets/videoplay1.png')),
                                        ),
                                        const SizedBox(width: 20),
                                        SizedBox(
                                            height: 34,
                                            width: 34,
                                            child: Image.asset(
                                                'assets/roatact.png')),
                                      ],
                                    ),
                                    const Expanded(child: SizedBox(height: 20)),
                                  ],
                                ),
                              ],
                            ),
                          ) : Obx(
                            () => Stack(
                              children: [
                                SizedBox(
                                    height: Get.size.height,
                                    width: Get.size.width,
                                    child: Image.asset('assets/story0.3.png',fit: BoxFit.fill,)),
                                SizedBox(
                                  height: Get.size.height,
                                  width: Get.size.width,
                                  child: addpostScreenController.imagePath.isNotEmpty ? Image.file(File(addpostScreenController.imagePath.toString())) : const SizedBox(),
                                ),
                                Column(
                                  children: [
                                    const SizedBox(height: 20),
                                    Container(
                                      height: 42,
                                      width: 126,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(100),
                                        color: Colors.black.withOpacity(0.25),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            height: 18,
                                            width: 18,
                                            child: Image.asset('assets/colorfilter1.png'),
                                          ),
                                          const SizedBox(width: 10),
                                          const Text('Add Filter', style: TextStyle(fontSize: 14, color: Colors.white),),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 100),
                                    ListView.builder(
                                      scrollDirection: Axis.vertical,
                                      shrinkWrap: true,
                                      itemCount: img2.length,
                                      itemBuilder: (context, index) {
                                        return ListTile(
                                          trailing: Container(
                                              height: 48,
                                              width: 48,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                  BorderRadius.circular(50),
                                                  color: Colors.black.withOpacity(0.25)),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  SizedBox(height: 24,width: 24,child: Image.asset(img2[index])),
                                                ],
                                              )
                                          ),
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 140),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        SizedBox(
                                            height: 34,
                                            width: 34,
                                            child: Image.asset('assets/gallarry.png')),
                                        const SizedBox(width: 20),
                                        InkWell(
                                          onTap: () {
                                            addpostScreenController.getImage();
                                          },
                                          child: SizedBox(
                                              height: 64,
                                              width: 64,
                                              child: Image.asset('assets/videoplay2.png')),
                                        ),
                                        const SizedBox(width: 20),
                                        SizedBox(
                                            height: 34,
                                            width: 34,
                                            child: Image.asset('assets/roatact.png')),
                                      ],
                                    ),
                                    const Expanded(child: SizedBox(height: 20)),
                                  ],
                                ),
                              ],
                            ),
                          );
            }
          },
        ));
  }
}

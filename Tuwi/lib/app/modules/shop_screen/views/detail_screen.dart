import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:sociogram/app/modules/shop_screen/views/viewstore.dart';
import 'package:sociogram/config/app_color.dart';
import 'package:sociogram/config/common_button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../../config/app_contents.dart';

class DetailScreenView extends StatefulWidget {
  const DetailScreenView({super.key});

  @override
  State<DetailScreenView> createState() => _DetailScreenViewState();
}

class _DetailScreenViewState extends State<DetailScreenView> {
  PageController pageController = PageController();
  int selectIndex = 0;
  int selectIndex1 = 0;

  List<Color> colors = [
    Colors.black,
    const Color(0xff0153FF),
    const Color(0xff94A3B8),
  ];
  List text = [
    '6 UK',
    '8 UK',
    '10 UK',
    '11 UK',
    '12 UK',
  ];
  List review = [
    'Abhishek Prasad',
    'Akhilesh Singh',
  ];
  List review1 = [
    'The material is of high quality, comfortable to wear\nwhen sweating, amazing!',
    'Suitable for keeping your body dry, or warm in humid\nconditions.',
  ];
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
      return Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: InkWell(
            onTap: () => Navigator.pop(context),
            child: const Icon(Icons.arrow_back, color: Colors.black,),
          ),
          title: const Text('Detail Product', style: TextStyle(fontSize: 18, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600, color: Colors.black),),
          centerTitle: true,
          actions: [
            Center(
              child: Stack(
                children: [
                  Image.asset('assets/shopping-bag1.png', height: 24, width: 24,),
                  Positioned(
                    left: 11,
                    child: Container(
                      height: 14,
                      width: 14,
                      decoration: BoxDecoration(
                        color: const Color(0xffFF4D2D),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: const Center(child: Text('2', style: TextStyle(fontSize: 10, fontFamily: 'Urbanist-medium', fontWeight: FontWeight.w500, color: Colors.white),),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 15,),
          ],
        ),
        bottomNavigationBar: BottomAppBar(
          height: 96,
          color: Colors.white,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Expanded(child: SizedBox(height: 10,)),
              const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Total Price :', style: TextStyle(fontSize: 14, color: Color(0xff64748B), fontFamily: 'Urbanist-regular'),),
                  Text('\$119,00', style: TextStyle(fontSize: 20, color: Color(0xff0F172A), fontFamily: 'Urbanist'),),
                ],
              ),
              const Expanded(child: SizedBox(width: 80,)),
              product(text: 'BUY NOW', onPress: () {},),
              const SizedBox(width: 15,),
              FloatingActionButton(
                heroTag: null,
                elevation: 0,
                backgroundColor: const Color(0xff021F31),
                onPressed: () {},
                child: Image.asset('assets/shopping-prod.png', height: 24,),
              ),
              const Expanded(child: SizedBox(width: 10,)),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 325,
                    width: MediaQuery.of(context).size.width,
                    child: PageView(
                      controller: pageController,
                      children: [
                        Image.asset(Appcontent.product1),
                        Image.asset(Appcontent.product2),
                        Image.asset(Appcontent.product3),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 20,
                    right: 20,
                    child: Container(
                      height: 128,
                      width: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: ListView.builder(
                        itemCount: colors.length,
                        itemBuilder: (context, index) {
                          return Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const SizedBox(height: 5,),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectIndex = index;
                                  });
                                },
                                child: Container(
                                  height: 32,
                                  width: 32,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(100),
                                    color: colors[index],
                                  ),
                                  child: selectIndex == index? Image.asset('assets/tick-circle.png') : const SizedBox(),
                                ),
                              ),
                            ],
                          );
                        },),
                    ),
                  ),

                  Positioned(
                    left: 150,
                    bottom: 20,
                    child: SmoothPageIndicator(
                      controller: pageController,
                      count: 3,
                      effect: const ExpandingDotsEffect(
                        activeDotColor: AppColor.purple,
                        dotColor: Color(0xffE2E8F0),
                        dotHeight: 4,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10 ,),
              ListTile(
                leading: const Text('NBA Shoes', style: TextStyle(fontSize: 14, fontFamily: 'Urbanist-regular', color: Color(0xff64748B)),),
                trailing: FloatingActionButton(
                  elevation: 0,
                  backgroundColor: const Color(0xffFF4D2D),
                  onPressed: () {},
                  child: Image.asset('assets/archive-tick1.png', height: 18,),
                ),
              ),
              const ListTile(
                title: Text('Men Wonder-13 Sports Shoes', style: TextStyle(fontSize: 16, fontFamily: 'Urbanist-semibold', color: Color(0xff64748B)),),
                subtitle: Row(
                  children: [
                    Text('\$449,00  ', style: TextStyle(fontSize: 20, fontFamily: 'Urbanist', color: Color(0xffFF4D2D)),),
                    Text('\$699,00', style: TextStyle(fontSize: 14, fontFamily: 'Urbanist', color: Color(0xff64748B), decoration: TextDecoration.lineThrough),),
                  ],
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 15),
                child: Text('Select Size', style: TextStyle(fontSize: 16, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600),),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 15, top: 10),
                child: SizedBox(
                  height: 44,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectIndex1 = index;
                          });
                        },
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              decoration: BoxDecoration(
                                color: selectIndex1 == index ? AppColor.purple : Colors.white,
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(color: selectIndex1 == index ? Colors.white : AppColor.purple),
                              ),
                              child: Center(
                                child: Text(text[index], style: TextStyle(fontSize: 14, color: selectIndex1 == index ? Colors.white : AppColor.purple, fontFamily: 'Urbanist-bold')),
                              ),
                            ),
                            const SizedBox(width: 10,),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 15, top: 10),
                child: Text('Desctription', style: TextStyle(fontSize: 16, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600),),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 15, top: 10),
                child: Text('Height increasing non marking Eva sole made with light\nweight compound and orthopedic memory foam shoes\nwhich provides extra comfort to your feet with a perfect\ngrip. Features Mega Pillow technology for added vacuum\nbased air cushion under your heels.', style: TextStyle(fontSize: 14, fontFamily: 'Urbanist-regular', fontWeight: FontWeight.w400, color: Color(0xff64748B)),),
              ),

              const Padding(
                padding: EdgeInsets.only(left: 15, top: 15),
                child: Text('About Store', style: TextStyle(fontSize: 16, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600),),
              ),

              InkWell(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewStorescreen(),)),
                child: ListTile(
                  leading: Container(
                    height: 48,
                    width: 48,
                      decoration: BoxDecoration(
                          image: const DecorationImage(image: AssetImage('assets/05.png',),fit: BoxFit.fill),
                          borderRadius: BorderRadius.circular(100)),
                  ),
                  title: const Text('ASIAN Store', style: TextStyle(fontSize: 16, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600),),
                  subtitle: Row(
                    children: [
                      Image.asset('assets/location1.png', height: 16,),
                      const Text('  Beaverton US', style: TextStyle(fontSize: 12, fontFamily: 'Urbanist-regular', fontWeight: FontWeight.w400),)
                    ],
                  ),
                  trailing: Container(
                    height: 32,
                    width: 83,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: const Color(0xffE2E8F0)),
                    ),
                    child: const Center(
                      child: Text('Follow', style: TextStyle(fontSize: 12, color: AppColor.purple, fontFamily: 'Urbanist-bold')),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    RichText(
                        text: const TextSpan(
                          children: [
                            TextSpan(text: '4.8 ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'Urbanist-semibold', color: Color(0xff475569))),
                            TextSpan(text: 'Rating Store', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, fontFamily: 'Urbanist-regular', color: Color(0xff64748B))),
                            TextSpan(text: '  |  ', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, fontFamily: 'Urbanist-regular', color: Color(0xff64748B))),
                            TextSpan(text: '890 ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'Urbanist-semibold', color: Color(0xff475569))),
                            TextSpan(text: 'Products', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, fontFamily: 'Urbanist-regular', color: Color(0xff64748B))),
                          ],
                        )),
                    const Expanded(child: SizedBox(width: 105,)),
                    Container(
                      height: 32,
                      width: 83,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: const Color(0xffE2E8F0)),
                      ),
                      child: const Center(
                        child: Text('Store', style: TextStyle(fontSize: 12, color: AppColor.purple, fontFamily: 'Urbanist-bold')),
                      ),
                    ),
                    const SizedBox(width: 15,),
                  ],
                ),
              ),

              const ListTile(
                leading: Text('Review', style: TextStyle(fontSize: 16, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600),),
                trailing: Text('View All', style: TextStyle(fontSize: 12, fontFamily: 'Urbanist-medium', fontWeight: FontWeight.w500, color: AppColor.purple),),
              ),

              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.amber,),
                        RichText(
                            text: const TextSpan(
                              children: [
                                TextSpan(text: '  4.8 ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'Urbanist-semibold', color: Color(0xff475569))),
                                TextSpan(text: ' (1.342 Review)', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, fontFamily: 'Urbanist-medium ', color: Color(0xff64748B))),
                              ],
                            )),
                      ],
                    ),
                  ],
                ),
              ),

              ListView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                itemCount: review.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(left: 30, top: 10, right: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(review[index], style: const TextStyle(fontSize: 14, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600),),
                            const Expanded(child: SizedBox(width: 200,)),
                            const Text('Today', style: TextStyle(fontSize: 12, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w400, color: Color(0xff64748B)),),
                            // Expanded(child: SizedBox(width: 10,)),
                          ],
                        ),
                        Row(
                          children: [
                            RatingBar.builder(
                              itemSize: 20,
                              initialRating: 5,
                              minRating: 1,
                              itemCount: 5,
                              itemBuilder: (context, index) => const Icon(Icons.star, color: Colors.amber,),
                              onRatingUpdate: (value) {},
                            ),
                          ],
                        ),
                        const SizedBox(height: 10,),
                        Text(review1[index], style: const TextStyle(fontSize: 14, color: Color(0xff64748B), fontFamily: 'Urbanist-medium'),)
                      ],
                    ),
                  );
                },)
            ],
          ),
        ),
      );
    },);
  }
}
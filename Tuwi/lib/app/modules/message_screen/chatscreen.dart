import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  TextEditingController message = TextEditingController();

  List img = [
    'assets/chat1.png',
    'assets/chat2.png',
    'assets/chat3.png',
    'assets/chat4.png',
    'assets/chat5.png',
    'assets/chat6.png',
  ];
  List text = [
    'Camera',
    'Galery',
    'Document',
    'Audio',
    'Location',
    'Contact',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          backgroundColor: Colors.white,
          floatingActionButtonLocation:
              FloatingActionButtonLocation.centerFloat,
          floatingActionButton:  Container(
            height: 40,
            color: Colors.white,
            child: Center(
              child: ListTile(
                leading: Container(
                  height: 36,
                  width: 36,
                  decoration: BoxDecoration(
                      image: const DecorationImage(
                        image: AssetImage(
                          'assets/05.png',
                        ),
                      ),
                      borderRadius: BorderRadius.circular(100)),
                ),
                title: SizedBox(
                  height: 40,
                  child: TextField(
                    style: const TextStyle(color: Colors.black),
                    decoration: InputDecoration(
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                      hintText: 'Type something in here...',
                      hintStyle: const TextStyle(
                          color: Color(0xffCBD5E1),
                          fontFamily: 'Urbanist-medium',
                          fontWeight: FontWeight.w500),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                  backgroundColor: Colors.transparent,
                                  context: context,
                                  builder: (context) {
                                    return Container(
                                      height: 300,
                                      decoration: const BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.only(
                                            topRight: Radius.circular(20),
                                            topLeft: Radius.circular(20),
                                          )),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(height: 15,),
                                          const Center(child: Text('More Menu', style: TextStyle(fontSize: 16, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600),)),
                                          const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                                            child: Divider(height: 2, thickness: 1, color: Color(0xffE2E8F0),),
                                          ),
                                          GridView.builder(
                                            itemCount: img.length,
                                            scrollDirection: Axis.vertical,
                                            shrinkWrap: true,
                                            gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 4),
                                            itemBuilder: (context, index) {
                                              return Column(
                                                children: [
                                                  Image.asset(img[index], height: 44, width: 44,),
                                                  const SizedBox(height: 10,),
                                                  Text(text[index], style: const TextStyle(fontSize: 12, fontFamily: 'Urbanist-medium', fontWeight: FontWeight.w500),),
                                                ],
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              child: Image.asset('assets/happyemoji.png', height: 16, width: 16,)),
                          const SizedBox(width: 10,),
                          InkWell(
                              onTap: () {
                                showModalBottomSheet(
                                  backgroundColor: Colors.transparent,
                                  context: context,
                                  builder: (context) {
                                    return Container(
                                      height: 300,
                                      decoration: const BoxDecoration(
                                        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
                                        color: Colors.white,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          const SizedBox(
                                            height: 15,
                                          ),
                                          const Center(
                                              child: Text(
                                                'More Menu',
                                                style: TextStyle(
                                                    fontSize: 16,
                                                    fontFamily: 'Urbanist-semibold',
                                                    fontWeight: FontWeight.w600),
                                              )),
                                          const Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 20, vertical: 20),
                                            child: Divider(
                                              height: 2,
                                              thickness: 1,
                                              color: Color(0xffE2E8F0),
                                            ),
                                          ),
                                          GridView.builder(
                                            itemCount: img.length,
                                            scrollDirection: Axis.vertical,
                                            shrinkWrap: true,
                                            gridDelegate:
                                            const SliverGridDelegateWithFixedCrossAxisCount(
                                                crossAxisCount: 4),
                                            itemBuilder: (context, index) {
                                              return Column(
                                                children: [
                                                  Image.asset(
                                                    img[index],
                                                    height: 44,
                                                    width: 44,
                                                  ),
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  Text(
                                                    text[index],
                                                    style: const TextStyle(
                                                        fontSize: 12,
                                                        fontFamily:
                                                        'Urbanist-medium',
                                                        fontWeight:
                                                        FontWeight.w500),
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              child: const Icon(Icons.more_vert, color: Colors.grey, size: 16)),
                          const SizedBox(
                            width: 10,
                          ),
                        ],
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                trailing: SizedBox(
                  height: 40,
                  width: 40,
                  child: FloatingActionButton(
                    heroTag: null,
                    backgroundColor: const Color(0xff3BBAA6),
                    elevation: 0,
                    onPressed: () {},
                    child: Image.asset(
                      'assets/send.png',
                      height: 24,
                      width: 24,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // bottomNavigationBar:
          // Chat info
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            leading: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                  ),
                ),
                Stack(
                  children: [
                    SizedBox(
                      height: 32,
                      width: 32,
                      child: Container(
                        decoration: BoxDecoration(
                            image: const DecorationImage(
                              image: AssetImage('assets/05.png'),
                            ),
                            borderRadius: BorderRadius.circular(100)),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 18,
                      child: Container(
                        height: 12,
                        width: 12,
                        decoration: BoxDecoration(
                          color: const Color(0xff0AD67E),
                          borderRadius: BorderRadius.circular(100),
                          border: Border.all(color: Colors.white, width: 1),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'M.S Dhoni',
                  style: TextStyle(
                      fontSize: 14,
                      fontFamily: 'Urbanist-semibold',
                      fontWeight: FontWeight.w600,
                      color: Colors.black),
                ),
                Row(
                  children: [
                    const Text(
                      'Online ',
                      style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'Urbanist-semibold',
                          fontWeight: FontWeight.w600,
                          color: Color(0xff0AD67E)),
                    ),
                    Container(
                      height: 4,
                      width: 4,
                      decoration: BoxDecoration(
                        color: const Color(0xff0AD67E),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const Text(
                      ' Typing Message...',
                      style: TextStyle(
                          fontSize: 10,
                          fontFamily: 'Urbanist-regular',
                          fontWeight: FontWeight.w400,
                          color: Color(0xff94A3B8)),
                    ),
                  ],
                ),
              ],
            ),
            actions: [
              Image.asset(
                'assets/call.png',
                height: 24,
                width: 24,
              ),
              const SizedBox(
                width: 15,
              ),
              Image.asset(
                'assets/video.png',
                height: 24,
                width: 24,
              ),
              const SizedBox(
                width: 15,
              ),
              const Icon(
                Icons.more_vert,
                color: Color(0xff64748B),
                size: 24,
              ),
              const SizedBox(
                width: 15,
              ),
            ],
          ),
          // Chat
          body: SizedBox(
            height: Get.size.height,
            width: Get.size.width,
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: SizedBox(
                      height: 32,
                      width: 75,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: ButtonStyle(
                          shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  side:  BorderSide(color: Colors.grey.shade100))),
                        ),
                        child: const Center(
                            child: Text(
                          'Today',
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Urbanist-semibold',
                              color: Color(0xff3BBAA6)),
                        )),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        '09.35 AM',
                        style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Urbanist-medium',
                            fontWeight: FontWeight.w500,
                            color: Color(0xff64748B)),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      Container(
                        height: 95,
                        width: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey.shade100,
                        ),
                        child: const Center(
                            child: Text(
                          "Sorry for just replying to\nyour message. of course it's\na very memorable thing for\nme friend.",
                          style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              fontFamily: 'Urbanist-regular',
                              color: Colors.black),
                        )),
                      ),
                      Container(
                        height: 24,
                        width: 24,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        child: Container(
                          height: 173,
                          width: Get.size.width,
                          decoration: BoxDecoration(
                              image: const DecorationImage(
                                  image: AssetImage(
                                    'assets/05.png',
                                  ),
                                  fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(100)),
                        ),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        '09.38 AM',
                        style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Urbanist-medium',
                            fontWeight: FontWeight.w500,
                            color: Color(0xff64748B)),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      Container(
                        height: 40,
                        width: 111,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey.shade100,
                        ),
                        child: const Center(
                            child: Text(
                          "How are you?",
                          style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              fontFamily: 'Urbanist-regular',
                              color: Colors.black),
                        )),
                      ),
                      Container(
                        height: 24,
                        width: 24,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        child: Container(
                          height: 173,
                          width: Get.size.width,
                          decoration: BoxDecoration(
                              image: const DecorationImage(
                                  image: AssetImage(
                                    'assets/05.png',
                                  ),
                                  fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(100)),
                        ),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const SizedBox(
                        width: 15,
                      ),
                      Container(
                        height: 24,
                        width: 24,
                        margin: const EdgeInsets.symmetric(horizontal: 10),
                        child: Container(
                          height: 173,
                          width: Get.size.width,
                          decoration: BoxDecoration(
                              image: const DecorationImage(
                                  image: AssetImage(
                                    'assets/02.png',
                                  ),
                                  fit: BoxFit.fill),
                              borderRadius: BorderRadius.circular(100)),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Container(
                        height: 40,
                        width: 147,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color:  Colors.grey.shade100,
                        ),
                        child: const Center(
                            child: Text(
                          "I’m fine, thanks bro.",
                          style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              fontFamily: 'Urbanist-regular',
                              color: Colors.black),
                        )),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                      const Text(
                        '09.40 AM',
                        style: TextStyle(
                            fontSize: 12,
                            fontFamily: 'Urbanist-medium',
                            fontWeight: FontWeight.w500,
                            color: Color(0xff64748B)),
                      ),
                      const SizedBox(
                        width: 15,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      }

}

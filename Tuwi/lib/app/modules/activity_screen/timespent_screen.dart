import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

import '../../../config/app_color.dart';
import 'activity_screen_controller.dart';

// ignore: must_be_immutable
class TimespentScreenView extends GetView<ActivityScreenController> {
   TimespentScreenView({Key? key}) : super(key: key);
   ActivityScreenController activityScreenController = Get.put(ActivityScreenController());
  List<ChartData> chartData = [
    ChartData(1, 15,0),
    ChartData(2, 23,0),
    ChartData(3, 34,0),
    ChartData(4, 25,0),
    ChartData(5, 40,0)
  ];

  @override
  Widget build(BuildContext context) {
    List text = [
      'Setting Limit',
      'Set Reminder',
      'Setting Notification',
    ];
    List sutextn = [
      "Review all changes you've made to your account.",
      "Review all changes you've made to your account.",
      "Review all changes you've made to your account.",
    ];
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: const Icon(Icons.arrow_back, color: Colors.black,),
        ),
        title: const Text('Time Spent', style: TextStyle(fontSize: 18, color: Colors.black, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600),),
        centerTitle: true,
        actions: [
          SizedBox(
              height: 24,
              width: 24,
              child: Image.asset('assets/info-circle1.png')),
          const SizedBox(width: 15,),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ListTile(
              title: const Text('Daily Avarage', style: TextStyle(fontSize: 16, color: Color(0xff64748B), fontFamily: 'Urbanist-medium', fontWeight: FontWeight.w500),),
              subtitle: const Text('2h 12m 48s', style: TextStyle(fontSize: 32, color: Color(0xff021F31), fontWeight: FontWeight.w600, fontFamily: 'Urbanist-bold'),),
              trailing: Container(
                height: 42,
                width: 122,
                decoration: BoxDecoration(
                  color: AppColor.purple,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('1 Weeks', style: TextStyle(fontSize: 14, color: Colors.white),),
                    SizedBox(height: 10 ,),
                    Icon(Icons.keyboard_arrow_down, color: Colors.white,),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20,),
            // Padding(
            //   padding: const EdgeInsets.symmetric(horizontal: 10),
            //   child: SizedBox(
            //     height: 300,
            //     width: 500,
            //     child: SfCartesianChart(
            //         series: <ChartSeries<ChartData, int>>[
            //           ColumnSeries<ChartData, int>(
            //               dataSource: chartData,
            //               xValueMapper: (ChartData data, _) => data.x,
            //               yValueMapper: (ChartData data, _) => data.y,
            //               borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
            //             color: AppColor.purple,
            //           )
            //         ]
            //     ),
            //   ),
            // ),

            const SizedBox(height: 20,),
            Container(
              height: 330,
              color: Colors.white,
              child: Column(
                children: [
                  const Text('Manage Your Time', style: TextStyle(fontSize: 16, color: Colors.black, fontFamily: 'Urbanist-semibold', fontWeight: FontWeight.w600),),
                  const Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(
                      height: 40,
                      thickness: 1,
                      color: Color(0xffE2E8F0),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemCount: text.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(text[index], style: const TextStyle(fontSize: 16, fontFamily: 'Urbanist-medium', fontWeight: FontWeight.w500),),
                          subtitle: Text(sutextn[index], style: const TextStyle(fontSize: 12, color: Color(0xff64748B), fontFamily: 'Urbanist-medium', fontWeight: FontWeight.w500),),
                          trailing: const Icon(Icons.navigate_next, size: 20,),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChartData {
  ChartData(this.x, this.y, this.y1);
  final int x;
  final double y;
  final double y1;
}

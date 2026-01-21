import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:web_for_pract_1/list.dart';

import 'controller.dart';
import 'good_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Controller controller = Get.find<Controller>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffc7f9cc),
      appBar: AppBar(
        backgroundColor: Color(0xffcaf0f8),
        title: Column(
          children: [
            Container(
              padding: EdgeInsets.only(),
              child: NeumorphicText(
                'For the Students',
                textStyle: NeumorphicTextStyle( fontSize: 60),
                style: NeumorphicStyle(color:Color(0xffefebce),),
              ),
            ),
          ],
        ),
        actions:
        [
          SizedBox(
            child: NeumorphicButton(
              onPressed: () async {
                // Navigator.push(
                //   context,
                //   MaterialPageRoute(
                //     builder: (context) {
                //       return List_o_studs();
                //     },
                //   ),
                // );
                controller.users.value = await controller.api.getUsers();
                Get.to(List_o_studs()
                ,transition: Transition.leftToRight
                ,curve: Curves.easeIn);
              },
              child: Icon(Icons.list),
              style:NeumorphicStyle(color: Color(0xffcaf0f8),
              depth: 6,
              shape: NeumorphicShape.convex)
            ),
          ),
          // GradientButton(onPressed: () {  }, text: 'this',),
        ],
      ),
      body: Container(),
    );
  }
}

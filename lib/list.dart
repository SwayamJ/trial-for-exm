import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';

import 'Model/model.dart';
import 'api_service.dart';
import 'controller.dart';

class List_o_studs extends StatefulWidget {
  const List_o_studs({super.key});

  @override
  State<List_o_studs> createState() => _List_o_studsState();
}

class _List_o_studsState extends State<List_o_studs> {
  final Aservice api=Aservice();
  Controller controller = Get.find<Controller>();
  RxInt activeIndex = (-1).obs;
  RxBool isIndex = false.obs;
  TextEditingController titleC = TextEditingController();
  TextEditingController bodyC = TextEditingController();
  RxBool isSearching = false.obs;

  @override
  void initState(){
    super.initState();

  }
  Future<void> delete(String id) async {
    await api.delete(id!);
    controller.users.removeWhere((e)=>e.id == id!);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xffa3a380),
        title: Column(
          children: [
            Container(
                padding: EdgeInsets.only(),
                child: Text('List of Students', style: TextStyle(
                    color: Color(0xffefebce),
                    fontSize: 60
                ),)
            ),
          ],
        ),
        actions: [
          ElevatedButton(
              onPressed: (){
                Navigator.pop(context);
              },
              child: Icon(Icons.list),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffbb8588)
              )
          ),
          SizedBox(width: 10,),
          ElevatedButton(onPressed: (){

              showDialog(context: context, builder: (_){
                titleC.text = "";
                bodyC.text = "";
                return AlertDialog(
                  title: Text('add a new student'),
                  content:
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(controller: titleC,),
                      TextField(controller: bodyC,),
                    ],
                  ),
                  //..
                  actions: [
                    ElevatedButton(onPressed: (){
                      Get.back();
                    }, child: Text('cancel?'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),),
                    SizedBox(width: 10,),
                    ElevatedButton(onPressed: () async {
                      try {
                        await api.create(titleC.text, bodyC.text);
                        controller.users.add(
                            User(title: titleC.text, body: bodyC.text));
                        controller.users.refresh();
                        Get.back();
                      }
                      catch (e){
                        print(e);
                        print('%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%');
                        Get.snackbar('error', '$e');
                      }
                    }, child: Text('create'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),


                  ],
                );
              });

          }, child: Icon(Icons.add))
        ],
      ),
      body:
        Obx((){
          return  ListView.builder(
              itemCount: controller.users.length,
              itemBuilder: (context, index) {
              //final number = forList[index];
                User user = controller.users[index];
              return Obx((){
                return GestureDetector(
                  onTapDown:(_) {
                    activeIndex.value = index;
                  },
                  onTapUp: (_){
                    activeIndex.value = -1;
                  },
                  onTapCancel:(){
                    activeIndex.value = -1;
                  },
                  child: Neumorphic(
                    padding:EdgeInsets.only(),
                    style: NeumorphicStyle(
                      color: Color(0xffefbcd5),
                      depth: activeIndex.value == index ? 100 :4 ,

                    ),
                    // color:
                    // elevation: activeIndex.value == index ? 4 : 10 ,
                    child: Slidable(
                      key: const ValueKey(0),
                      startActionPane: ActionPane(motion: StretchMotion(), children: [SlidableAction(onPressed: (_)=>delete(user.id!)
                     ,icon:  Icons.delete,
                      backgroundColor: Colors.red,),
                        SlidableAction(onPressed: (_){
                          showDialog(context: context, builder: (_){
                            titleC.text = user.title!;
                            bodyC.text = user.body!;
                            return AlertDialog(
                              title: Text('do u want to update ${user.id}'),
                              content:
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextField(controller: titleC,),
                                  TextField(controller: bodyC,),
                                ],
                              ),
                              actions: [
                                ElevatedButton(onPressed: (){
                                  Get.back();
                                }, child: Text('cancel?'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                  ),),
                                SizedBox(width: 10,),
                                ElevatedButton(onPressed: () async {
                                  await api.update(user.id!, titleC.text, bodyC.text);
                                  user.title = titleC.text;
                                  user.body = bodyC.text;
                                  controller.users.refresh();
                                  Get.back();
                                }, child: Text('update'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                  ),
                                ),


                              ],
                            );
                          });
                        }, icon: Icons.star,
                        backgroundColor: Colors.green,),
                      ]),

                      child: ListTile(
                        title: Text(user.title!),
                        trailing:
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                NeumorphicButton(
                                    onPressed: () async {
                                  await api.delete(user.id!);
                                  controller.users.removeWhere((e)=>e.id == user.id!);
                                  }, child: Icon(Icons.delete)),
                                SizedBox(width: 10,),
                                NeumorphicButton(
                                    onPressed: (){
                                  showDialog(context: context, builder: (_){
                                    titleC.text = user.title!;
                                    bodyC.text = user.body!;
                                    return AlertDialog(
                                        title: Text('do u want to update ${user.id}'),
                                        content:
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              TextField(controller: titleC,),
                                              TextField(controller: bodyC,),
                                            ],
                                          ),
                                        actions: [
                                              ElevatedButton(onPressed: (){
                                                Get.back();
                                              }, child: Text('cancel?'),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.red,
                                                ),),
                                              SizedBox(width: 10,),
                                              ElevatedButton(onPressed: () async {
                                                await api.update(user.id!, titleC.text, bodyC.text);
                                                user.title = titleC.text;
                                                user.body = bodyC.text;
                                                controller.users.refresh();
                                                Get.back();
                                              }, child: Text('update'),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.green,
                                                ),
                                              ),
                      
                      
                                        ],
                                    );
                                  });
                                }, child: Text('update'),
                                style: NeumorphicStyle(
                                  color: Color(0xffefbcd5),
                                ),)
                              ],
                            ),
                      //..
                        ),
                    ),
                  ),

                );}

              );
            },);}
        )

//...
    );
  }
}

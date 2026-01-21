import 'package:get/get.dart';
import 'package:web_for_pract_1/api_service.dart';

import 'Model/model.dart';

class Controller extends GetxController{
  RxList<User> users=<User>[].obs;
  final api = Aservice();
  void delete(String id) async{
    await api.delete(id);
    users.removeWhere((e)=> e.id == id);
  }
RxList<User> search(String input){
  RxList<User> searched= <User>[].obs;
  for(User user in users){
    if(user.title!.contains(input)){
      searched.add(user);
    }
  }
  return searched;
}
}
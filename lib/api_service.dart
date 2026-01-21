  import 'dart:convert';
import 'dart:ui';

  import 'package:http/http.dart' as http;
import 'package:web_for_pract_1/controller.dart';

  import 'Model/model.dart';
  import 'package:get/get.dart';
  class Aservice{
    final url = "https://66ed228c380821644cdb9483.mockapi.io/trial";
    //Controller controller = Get.find<Controller>();
    Future<List<User>> getUsers() async {
      final response = await http.get(Uri.parse(url));
      if(response.statusCode == 200){
        List<dynamic> data = jsonDecode(response.body);
        return data.map((e) => User.fromJson(e)).toList();
      }else{
        throw Exception('failed to fetch');
      }
    }
    Future<void> delete(String id) async{
      final response =
      await http.delete(Uri.parse('$url/$id'));
      if(response.statusCode != 200){
        print("%%%%%%% could not delete %%%%%%%");
        throw Exception ('failed to delete');
      }
    }
    Future<void> update(String id,String title,String body ) async {
      final response = await http.put(Uri.parse('$url/$id'),
      headers: {
        'Content-Type': 'application/json'
      },
      body: jsonEncode({
          'title': title,
          'body': body
          }
      )
      );
      if(response.statusCode != 200){
        throw Exception('error updating');
      }
    }
    Future<User> create(String title,String body ) async {
        final response = await http.post(Uri.parse(url),
        headers: {
          'Content-Type': 'application/json'
        },
          body: jsonEncode({
            "title":title,
            "body":body,
          },)
        );
        if(response.statusCode ==200 || response.statusCode ==201){
          return User.fromJson(jsonDecode(response.body));
        }else{
          throw Exception('failed to create ${response.statusCode}');
        }

    }

    //..
  }
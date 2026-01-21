class User {
  String? id;
  String? title;
  String? body;

  User({this.id, required this.title, required this.body});
  factory User.fromJson(Map<String,dynamic> json){
    return User(
      id: json['id'],
      title: json['title'],
      body: json['body']
    );
  }
  //.....
  Map<String,dynamic> toJson(String id,String title,String body){
    return {
       'id':id,
      'title': title,
      'body': body,
    };
  }
}
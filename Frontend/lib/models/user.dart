class User{
  User({this.id,this.name,this.email});
  int? id;
  String? name;
  String? email;

  factory User.fromJson(Map<String, dynamic> data){
    return User(
        id: data['id'],
        name: data['name'],
        email: data['email'],
    );
  }
}
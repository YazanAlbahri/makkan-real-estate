class AppUser {
  AppUser({this.name,this.id});
  int? id;
  String? name;

  factory AppUser.fromJson(Map<String, dynamic> data){
    return AppUser(
        id: data['id'],
        name: data['name'],
    );
  }
}

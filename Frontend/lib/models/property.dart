import 'user.dart';

class Property {

  Property({
    this.id,
    this.price,
    this.imageUrl,
    this.images,
    this.type,
    this.area,
    this.location,
    this.rooms,
    this.propertyFor,
    this.personId,
    this.user,
    this.likesCount
  });

  int? id;
  int? personId;
  String? type;
  int? rooms;
  int? price;

  String? imageUrl;
  List<String>? images;

  String? location;
  String? propertyFor;
  int? area;

  User? user;
  final int? likesCount;

  factory Property.fromJson(Map<String, dynamic> data) {

    List<String> imageList = [];

    if (data['images'] != null && data['images'].isNotEmpty) {
      imageList = List<String>.from(
          data['images'].map((img) => img['url'] ?? "")
      );
    }

    return Property(
      id: data['id'],
      personId: data['user_id'],
      type: data['type'],
      rooms: data['rooms'],
      price: data['price'],
      imageUrl: data['image_url'],
      location: data['location'],
      propertyFor: data['property_for'],
      area: data['area'],
      images: imageList,
      user: data['user'] != null ? User.fromJson(data['user']) : null,
      likesCount: data['likes_count'],
    );
  }
}
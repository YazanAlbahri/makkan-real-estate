class Category {
  Category({required this.categories});
  final List<String> categories;

  factory Category.fromJson(List<dynamic> json) {
    return Category(categories: List<String>.from(json));
  }
}

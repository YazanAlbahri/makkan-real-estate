class PropertyFilter {
  final String? location;
  final String? propertyFor;
  final Set<String>? propertyTypes;
  final String? rooms;
  final double? minPrice;
  final double? maxPrice;

  PropertyFilter({this.location, this.propertyTypes, this.minPrice, this.maxPrice , this.rooms,this.propertyFor});
}

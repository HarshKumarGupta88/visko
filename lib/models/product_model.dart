class ProductModel {
  int? id;
  String? title;
  double? price;
  String? description;
  String? category;
  String? image;
  Map<String, dynamic>? rating;

  ProductModel({
    this.id,
    this.title,
    this.description,
    this.image,
    this.category,
    this.price,
    this.rating,
  });

  ProductModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    price = (json["price"] as num?)?.toDouble();
    description = json["description"];
    category = json["category"];
    image = json["image"];
    rating = json["rating"];
  }
}

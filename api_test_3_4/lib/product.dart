class Product {
  int id; 
  String title;
  String description;
  double price;
  String thumbnail;
  List<dynamic> images;

  Product({required this.id, 
      required this.title, required this.description, 
      required this.price, required this.thumbnail, required this.images});

  factory Product.fromJson (Map<String, dynamic> json) {
    var imagesJson = json["images"];
    List<dynamic> images = (imagesJson is List) ? imagesJson : [imagesJson];
     return Product(
      id: int.parse(json["id"])
      , title: json["title"], 
          description: json["description"], 
          // price: json["price"]
          price: double.parse(json["price"])
          , thumbnail: json["thumbnail"],
          // images: json["images"]
          images: images,
          );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description, 
      'price': price,
      'thumbnail': thumbnail, 
      'images': images
    };
  }
}


// class Product {
//   int id; 
//   String title;
//   String description;
//   double price;
//   String thumbnail;
//   List<String> images; // Chuyển đổi thành List<String> thay vì List<dynamic>

//   Product({
//     required this.id,
//     required this.title,
//     required this.description,
//     required this.price,
//     required this.thumbnail,
//     required this.images,
//   });

//   factory Product.fromJson(Map<String, dynamic> json) {
//     // Chuyển đổi giá trị của trường 'images' thành List<String>
//     List<dynamic> rawImages = json["images"];
//     List<String> stringImages = rawImages.map((image) => image.toString()).toList();

//     return Product(
//       id: json["id"],
//       title: json["title"],
//       description: json["description"],
//       price: json["price"],
//       thumbnail: json["thumbnail"],
//       images: stringImages,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'title': title,
//       'description': description,
//       'price': price,
//       'thumbnail': thumbnail,
//       'images': images,
//     };
//   }
// }

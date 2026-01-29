
 class get_request_model {
  int? id;
  String? name;
  String? imageurl;
  String? imagepublicid;

  get_request_model({this.id, this.name, this.imageurl, this.imagepublicid});

  get_request_model.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    imageurl = json['image_url'];
    imagepublicid = json['image_public_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    data['image_url'] = imageurl;
    data['image_public_id'] = imagepublicid;
    return data;
  }
}

 class Product {
   final int id;
   final String title;
   final double price;
   final String description;
   final String category;
   final String image;
   final double rating;

   Product({
     required this.id,
     required this.title,
     required this.price,
     required this.description,
     required this.category,
     required this.image,
     required this.rating,
   });

   factory Product.fromJson(Map<String, dynamic> json) {
     return Product(
       id: json['id'],
       title: json['title'],
       price: json['price'].toDouble(),
       description: json['description'],
       category: json['category'],
       image: json['image'],
       rating: json['rating']['rate'].toDouble(),
     );
   }
 }
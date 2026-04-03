class Product {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;
  Rating rating;
  Specs specs;
  int? qty;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
    required this.specs,
    this.qty
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      category: json['category'],
      image: json['image'],
      rating: Rating.fromJson(json['rating']),
      specs: Specs.fromJson(json['specs']),
    );
  }
}

class Rating {
  double rate;
  int count;
  Rating({required this.rate, required this.count});

  factory Rating.fromJson(Map<String, dynamic> json) {
    return Rating(rate: (json['rate'] as num).toDouble(), count: json['count']);
  }
}

class Specs {
  String cpu;
  String ram;
  String storage;
  String display;
  String gpu;
  String battery;

  Specs({
    required this.cpu,
    required this.ram,
    required this.storage,
    required this.display,
    required this.gpu,
    required this.battery,
  });

  factory Specs.fromJson(Map<String, dynamic> json) {
    return Specs(
      cpu: json['cpu'],
      ram: json['ram'],
      storage: json['storage'],
      display: json['display'],
      gpu: json['gpu'],
      battery: json['battery'],
    );
  }
}

class ShopDetailModel {
  int? id;
  String? shopName;
  String? image;
  String? icon;
  dynamic shopDetailModelCategories;
  String? phone;
  String? whatsapp;
  String? website;
  String? location;
  String? description;
  String? address;
  String? openingTime;
  String? closingTime;
  String? workingDays;
  String? priority;
  int? areaId;
  String? email;
  String? averageRating;
  List<Category>? categories;
  Area? area;
  List<Product>? products;

  ShopDetailModel({
    this.id,
    this.shopName,
    this.image,
    this.icon,
    this.shopDetailModelCategories,
    this.phone,
    this.whatsapp,
    this.website,
    this.location,
    this.description,
    this.address,
    this.openingTime,
    this.closingTime,
    this.workingDays,
    this.priority,
    this.areaId,
    this.email,
    this.averageRating,
    this.categories,
    this.area,
    this.products,
  });

  factory ShopDetailModel.fromJson(Map<String, dynamic> json) =>
      ShopDetailModel(
        id: json["id"],
        shopName: json["shopName"],
        image: json["image"],
        icon: json["icon"],
        shopDetailModelCategories: json["categories"],
        phone: json["phone"],
        whatsapp: json["whatsapp"],
        website: json["website"],
        location: json["location"],
        description: json["description"],
        address: json["address"],
        openingTime: json["openingTime"],
        closingTime: json["closingTime"],
        workingDays: json["workingDays"],
        priority: json["priority"],
        areaId: json["area_id"],
        email: json["email"],
        averageRating: json["averageRating"],
        categories: json["Categories"] == null
            ? []
            : List<Category>.from(
                json["Categories"]!.map((x) => Category.fromJson(x)),
              ),
        area: json["Area"] == null ? null : Area.fromJson(json["Area"]),
        products: json["products"] == null
            ? []
            : List<Product>.from(
                json["products"]!.map((x) => Product.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "shopName": shopName,
    "image": image,
    "icon": icon,
    "categories": shopDetailModelCategories,
    "phone": phone,
    "whatsapp": whatsapp,
    "website": website,
    "location": location,
    "description": description,
    "address": address,
    "openingTime": openingTime,
    "closingTime": closingTime,
    "workingDays": workingDays,
    "priority": priority,
    "area_id": areaId,
    "email": email,
    "averageRating": averageRating,
    "Categories": categories == null
        ? []
        : List<dynamic>.from(categories!.map((x) => x.toJson())),
    "Area": area?.toJson(),
    "products": products == null
        ? []
        : List<dynamic>.from(products!.map((x) => x.toJson())),
  };
}

class Area {
  int? id;
  String? name;

  Area({this.id, this.name});

  factory Area.fromJson(Map<String, dynamic> json) =>
      Area(id: json["id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"id": id, "name": name};
}

class Category {
  int? id;
  String? categoryName;

  Category({this.id, this.categoryName});

  factory Category.fromJson(Map<String, dynamic> json) =>
      Category(id: json["id"], categoryName: json["categoryName"]);

  Map<String, dynamic> toJson() => {"id": id, "categoryName": categoryName};
}

class Product {
  int? id;
  String? productName;
  String? image;
  int? originalPrice;
  String? offerPercentage;
  int? offerPrice;

  Product({
    this.id,
    this.productName,
    this.image,
    this.originalPrice,
    this.offerPercentage,
    this.offerPrice,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json["id"],
    productName: json["productName"],
    image: json["image"],
    originalPrice: json["originalPrice"],
    offerPercentage: json["offerPercentage"],
    offerPrice: json["offerPrice"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "productName": productName,
    "image": image,
    "originalPrice": originalPrice,
    "offerPercentage": offerPercentage,
    "offerPrice": offerPrice,
  };
}

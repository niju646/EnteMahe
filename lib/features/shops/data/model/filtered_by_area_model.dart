class FilteredByAreaModel {
  int? id;
  String? image;
  String? shopName;
  String? priority;
  int? areaId;
  String? phone;
  String? openingTime;
  String? closingTime;
  int? rating;
  List<Category>? categories;
  Area? area;

  FilteredByAreaModel({
    this.id,
    this.image,
    this.shopName,
    this.priority,
    this.areaId,
    this.phone,
    this.openingTime,
    this.closingTime,
    this.rating,
    this.categories,
    this.area,
  });

  factory FilteredByAreaModel.fromJson(Map<String, dynamic> json) =>
      FilteredByAreaModel(
        id: json["id"],
        image: json["image"],
        shopName: json["shopName"],
        priority: json["priority"],
        areaId: json["area_id"],
        phone: json["phone"],
        openingTime: json["openingTime"],
        closingTime: json["closingTime"],
        rating: json["rating"],
        categories: json["Categories"] == null
            ? []
            : List<Category>.from(
                json["Categories"]!.map((x) => Category.fromJson(x)),
              ),
        area: json["Area"] == null ? null : Area.fromJson(json["Area"]),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "image": image,
    "shopName": shopName,
    "priority": priority,
    "area_id": areaId,
    "phone": phone,
    "openingTime": openingTime,
    "closingTime": closingTime,
    "rating": rating,
    "Categories": categories == null
        ? []
        : List<dynamic>.from(categories!.map((x) => x.toJson())),
    "Area": area?.toJson(),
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

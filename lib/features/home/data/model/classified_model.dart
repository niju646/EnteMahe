class ClassifiedModel {
  int? id;
  String? itemName;
  dynamic price;
  dynamic image;
  String? phone;
  String? priority;
  dynamic fromDate;
  dynamic validityDate;
  ItemCategory? itemCategory;
  Area? area;
  List<ClassifiedImage>? classifiedImages;

  ClassifiedModel({
    this.id,
    this.itemName,
    this.price,
    this.image,
    this.phone,
    this.priority,
    this.fromDate,
    this.validityDate,
    this.itemCategory,
    this.area,
    this.classifiedImages,
  });

  factory ClassifiedModel.fromJson(Map<String, dynamic> json) =>
      ClassifiedModel(
        id: json["id"],
        itemName: json["itemName"],
        price: json["price"],
        image: json["image"],
        phone: json["phone"],
        priority: json["priority"],
        fromDate: json["fromDate"],
        validityDate: json["validityDate"],
        itemCategory: json["itemCategory"] == null
            ? null
            : ItemCategory.fromJson(json["itemCategory"]),
        area: json["Area"] == null ? null : Area.fromJson(json["Area"]),
        classifiedImages: json["ClassifiedImages"] == null
            ? []
            : List<ClassifiedImage>.from(
                json["ClassifiedImages"]!.map(
                  (x) => ClassifiedImage.fromJson(x),
                ),
              ),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "itemName": itemName,
    "price": price,
    "image": image,
    "phone": phone,
    "priority": priority,
    "fromDate": fromDate,
    "validityDate": validityDate,
    "itemCategory": itemCategory?.toJson(),
    "Area": area?.toJson(),
    "ClassifiedImages": classifiedImages == null
        ? []
        : List<dynamic>.from(classifiedImages!.map((x) => x.toJson())),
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

class ClassifiedImage {
  int? id;
  String? image;

  ClassifiedImage({this.id, this.image});

  factory ClassifiedImage.fromJson(Map<String, dynamic> json) =>
      ClassifiedImage(id: json["id"], image: json["image"]);

  Map<String, dynamic> toJson() => {"id": id, "image": image};
}

class ItemCategory {
  int? id;
  String? categoryName;

  ItemCategory({this.id, this.categoryName});

  factory ItemCategory.fromJson(Map<String, dynamic> json) =>
      ItemCategory(id: json["id"], categoryName: json["categoryName"]);

  Map<String, dynamic> toJson() => {"id": id, "categoryName": categoryName};
}

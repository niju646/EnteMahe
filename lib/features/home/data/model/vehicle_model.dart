class VehicleModel {
  int? id;
  String? ownerName;
  String? vehicleNumber;
  String? image;
  String? priority;
  TaxiCategory? taxiCategory;
  Area? area;

  VehicleModel({
    this.id,
    this.ownerName,
    this.vehicleNumber,
    this.image,
    this.priority,
    this.taxiCategory,
    this.area,
  });

  factory VehicleModel.fromJson(Map<String, dynamic> json) => VehicleModel(
    id: json["id"],
    ownerName: json["ownerName"],
    vehicleNumber: json["vehicleNumber"],
    image: json["image"],
    priority: json["priority"],
    taxiCategory: json["taxiCategory"] == null
        ? null
        : TaxiCategory.fromJson(json["taxiCategory"]),
    area: json["Area"] == null ? null : Area.fromJson(json["Area"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "ownerName": ownerName,
    "vehicleNumber": vehicleNumber,
    "image": image,
    "priority": priority,
    "taxiCategory": taxiCategory?.toJson(),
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

class TaxiCategory {
  String? categoryName;
  int? id;

  TaxiCategory({this.categoryName, this.id});

  factory TaxiCategory.fromJson(Map<String, dynamic> json) =>
      TaxiCategory(categoryName: json["categoryName"], id: json["id"]);

  Map<String, dynamic> toJson() => {"categoryName": categoryName, "id": id};
}

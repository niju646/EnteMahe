class CategoryModel {
  int? id;
  String? categoryName;
  String? icon;

  CategoryModel({this.id, this.categoryName, this.icon});

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json["id"],
    categoryName: json["categoryName"],
    icon: json["icon"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "categoryName": categoryName,
    "icon": icon,
  };
}

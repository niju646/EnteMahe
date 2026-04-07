class TourismModel {
  int? id;
  String? placeName;
  Area? area;
  List<Image>? images;

  TourismModel({this.id, this.placeName, this.area, this.images});

  factory TourismModel.fromJson(Map<String, dynamic> json) => TourismModel(
    id: json["id"],
    placeName: json["placeName"],
    area: json["Area"] == null ? null : Area.fromJson(json["Area"]),
    images: json["images"] == null
        ? []
        : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "placeName": placeName,
    "Area": area?.toJson(),
    "images": images == null
        ? []
        : List<dynamic>.from(images!.map((x) => x.toJson())),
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

class Image {
  int? id;
  String? image;

  Image({this.id, this.image});

  factory Image.fromJson(Map<String, dynamic> json) =>
      Image(id: json["id"], image: json["image"]);

  Map<String, dynamic> toJson() => {"id": id, "image": image};
}

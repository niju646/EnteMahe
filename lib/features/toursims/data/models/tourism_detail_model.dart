class ToursimDetailModel {
  int? id;
  String? placeName;
  String? phone;
  String? description;
  int? areaId;
  String? startTime;
  String? endTime;
  String? entryFee;
  String? address;
  String? location;
  String? workingDays;
  int? priority;
  bool? trash;
  DateTime? createdAt;
  DateTime? updatedAt;
  List<Image>? images;

  ToursimDetailModel({
    this.id,
    this.placeName,
    this.phone,
    this.description,
    this.areaId,
    this.startTime,
    this.endTime,
    this.entryFee,
    this.address,
    this.location,
    this.workingDays,
    this.priority,
    this.trash,
    this.createdAt,
    this.updatedAt,
    this.images,
  });

  factory ToursimDetailModel.fromJson(Map<String, dynamic> json) =>
      ToursimDetailModel(
        id: json["id"],
        placeName: json["placeName"],
        phone: json["phone"],
        description: json["description"],
        areaId: json["area_id"],
        startTime: json["startTime"],
        endTime: json["endTime"],
        entryFee: json["entryFee"],
        address: json["address"],
        location: json["location"],
        workingDays: json["workingDays"],
        priority: json["priority"],
        trash: json["trash"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        images: json["images"] == null
            ? []
            : List<Image>.from(json["images"]!.map((x) => Image.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
    "id": id,
    "placeName": placeName,
    "phone": phone,
    "description": description,
    "area_id": areaId,
    "startTime": startTime,
    "endTime": endTime,
    "entryFee": entryFee,
    "address": address,
    "location": location,
    "workingDays": workingDays,
    "priority": priority,
    "trash": trash,
    "createdAt": createdAt?.toIso8601String(),
    "updatedAt": updatedAt?.toIso8601String(),
    "images": images == null
        ? []
        : List<dynamic>.from(images!.map((x) => x.toJson())),
  };
}

class Image {
  int? id;
  String? image;

  Image({this.id, this.image});

  factory Image.fromJson(Map<String, dynamic> json) =>
      Image(id: json["id"], image: json["image"]);

  Map<String, dynamic> toJson() => {"id": id, "image": image};
}

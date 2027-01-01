// To read and write JSON:
//
//   final ThreeImageModel = ThreeImageModelFromJson(json);
//   final json = ThreeImageModelToJson(ThreeImageModel);

import 'dart:convert';

ThreeImageModel threeImageModelFromJson(String str) => ThreeImageModel.fromMap(json.decode(str));

String threeImageModelToJson(ThreeImageModel data) => json.encode(data.toMap());

class ThreeImageModel {
  Collection? collection;

  ThreeImageModel({
    this.collection,
  });

  factory ThreeImageModel.fromMap(Map<String, dynamic> json) => ThreeImageModel(
    collection: json["collection"] == null ? null : Collection.fromMap(json["collection"]),
  );

  Map<String, dynamic> toMap() => {
    "collection": collection?.toMap(),
  };
}

class Collection {
  String? version;
  String? href;
  List<Item>? items;
  Metadata? metadata;
  List<CollectionLink>? links;

  Collection({
    this.version,
    this.href,
    this.items,
    this.metadata,
    this.links,
  });

  factory Collection.fromMap(Map<String, dynamic> json) => Collection(
    version: json["version"],
    href: json["href"],
    items: json["items"] == null ? null : List<Item>.from(json["items"]!.map((x) => Item.fromMap(x))),
    metadata: json["metadata"] == null ? null : Metadata.fromMap(json["metadata"]),
    links: json["links"] == null ? null : List<CollectionLink>.from(json["links"]!.map((x) => CollectionLink.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "version": version,
    "href": href,
    "items": items == null ? null : List<dynamic>.from(items!.map((x) => x.toMap())),
    "metadata": metadata?.toMap(),
    "links": links == null ? null : List<dynamic>.from(links!.map((x) => x.toMap())),
  };
}

class Item {
  String? href;
  List<Datum>? data;
  List<ItemLink>? links;

  Item({
    this.href,
    this.data,
    this.links,
  });

  factory Item.fromMap(Map<String, dynamic> json) => Item(
    href: json["href"],
    data: json["data"] == null ? null : List<Datum>.from(json["data"]!.map((x) => Datum.fromMap(x))),
    links: json["links"] == null ? null : List<ItemLink>.from(json["links"]!.map((x) => ItemLink.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "href": href,
    "data": data == null ? null : List<dynamic>.from(data!.map((x) => x.toMap())),
    "links": links == null ? null : List<dynamic>.from(links!.map((x) => x.toMap())),
  };
}

class Datum {
  String? center;
  DateTime? dateCreated;
  String? description;
  String? description508;
  List<String>? keywords;
  MediaType? mediaType;
  String? nasaId;
  String? secondaryCreator;
  String? title;

  Datum({
    this.center,
    this.dateCreated,
    this.description,
    this.description508,
    this.keywords,
    this.mediaType,
    this.nasaId,
    this.secondaryCreator,
    this.title,
  });

  factory Datum.fromMap(Map<String, dynamic> json) => Datum(
    center: json["center"],
    dateCreated: json["date_created"] == null ? null : DateTime.parse(json["date_created"]),
    description: json["description"],
    description508: json["description_508"],
    keywords: json["keywords"] == null ? null : List<String>.from(json["keywords"]!.map((x) => x)),
    mediaType: json["media_type"] == null ? null : mediaTypeValues.map[json["media_type"]]!,
    nasaId: json["nasa_id"],
    secondaryCreator: json["secondary_creator"],
    title: json["title"],
  );

  Map<String, dynamic> toMap() => {
    "center": center,
    "date_created": dateCreated?.toIso8601String(),
    "description": description,
    "description_508": description508,
    "keywords": keywords == null ? null : List<dynamic>.from(keywords!.map((x) => x)),
    "media_type": mediaTypeValues.reverse[mediaType],
    "nasa_id": nasaId,
    "secondary_creator": secondaryCreator,
    "title": title,
  };
}

enum MediaType {
  IMAGE
}

final mediaTypeValues = EnumValues({
  "image": MediaType.IMAGE
});

class ItemLink {
  String? href;
  Rel? rel;
  MediaType? render;
  int? width;
  int? size;
  int? height;

  ItemLink({
    this.href,
    this.rel,
    this.render,
    this.width,
    this.size,
    this.height,
  });

  factory ItemLink.fromMap(Map<String, dynamic> json) => ItemLink(
    href: json["href"],
    rel: json["rel"] == null ? null : relValues.map[json["rel"]]!,
    render: json["render"] == null ? null : mediaTypeValues.map[json["render"]]!,
    width: json["width"],
    size: json["size"],
    height: json["height"],
  );

  Map<String, dynamic> toMap() => {
    "href": href,
    "rel": relValues.reverse[rel],
    "render": mediaTypeValues.reverse[render],
    "width": width,
    "size": size,
    "height": height,
  };
}

enum Rel {
  ALTERNATE,
  PREVIEW,
  CANONICAL
}

final relValues = EnumValues({
  "alternate": Rel.ALTERNATE,
  "preview": Rel.PREVIEW,
  "canonical": Rel.CANONICAL
});

class CollectionLink {
  String? rel;
  String? prompt;
  String? href;

  CollectionLink({
    this.rel,
    this.prompt,
    this.href,
  });

  factory CollectionLink.fromMap(Map<String, dynamic> json) => CollectionLink(
    rel: json["rel"],
    prompt: json["prompt"],
    href: json["href"],
  );

  Map<String, dynamic> toMap() => {
    "rel": rel,
    "prompt": prompt,
    "href": href,
  };
}

class Metadata {
  int? totalHits;

  Metadata({
    this.totalHits,
  });

  factory Metadata.fromMap(Map<String, dynamic> json) => Metadata(
    totalHits: json["total_hits"],
  );

  Map<String, dynamic> toMap() => {
    "total_hits": totalHits,
  };
}

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

// Generated by https://quicktype.io

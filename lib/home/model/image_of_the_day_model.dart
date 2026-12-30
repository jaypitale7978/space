// To read and write JSON:
//
//   final imageOfTheDayModel = imageOfTheDayModelFromJson(json);
//   final json = imageOfTheDayModelToJson(imageOfTheDayModel);

import 'dart:convert';

List<ImageOfTheDayModel> imageOfTheDayModelFromJson(String str) => List<ImageOfTheDayModel>.from(json.decode(str).map((x) => ImageOfTheDayModel.fromMap(x)));

String imageOfTheDayModelToJson(List<ImageOfTheDayModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toMap())));

class ImageOfTheDayModel {
  DateTime? date;
  int? postId;
  String? title;
  String? permalink;
  MediaType? mediaType;
  String? explanation;
  String? credit;
  String? copyright;
  String? alt;
  String? url;
  String? hdurl;
  String? basicHtml;
  String? basicHtmlUrl;

  ImageOfTheDayModel({
    this.date,
    this.postId,
    this.title,
    this.permalink,
    this.mediaType,
    this.explanation,
    this.credit,
    this.copyright,
    this.alt,
    this.url,
    this.hdurl,
    this.basicHtml,
    this.basicHtmlUrl,
  });

  factory ImageOfTheDayModel.fromMap(Map<String, dynamic> json) => ImageOfTheDayModel(
    date: json["date"] == null ? null : DateTime.parse(json["date"]),
    postId: json["post_id"],
    title: json["title"],
    permalink: json["permalink"],
    mediaType: json["media_type"] == null ? null : mediaTypeValues.map[json["media_type"]]!,
    explanation: json["explanation"],
    credit: json["credit"],
    copyright: json["copyright"],
    alt: json["alt"],
    url: json["url"],
    hdurl: json["hdurl"],
    basicHtml: json["basic_html"],
    basicHtmlUrl: json["basic_html_url"],
  );

  Map<String, dynamic> toMap() => {
    "date": date == null ? null : "${date!.year.toString().padLeft(4, '0')}-${date!.month.toString().padLeft(2, '0')}-${date!.day.toString().padLeft(2, '0')}",
    "post_id": postId,
    "title": title,
    "permalink": permalink,
    "media_type": mediaTypeValues.reverse[mediaType],
    "explanation": explanation,
    "credit": credit,
    "copyright": copyright,
    "alt": alt,
    "url": url,
    "hdurl": hdurl,
    "basic_html": basicHtml,
    "basic_html_url": basicHtmlUrl,
  };
}

enum MediaType {
  IMAGE,
  VIDEO
}

final mediaTypeValues = EnumValues({
  "image": MediaType.IMAGE,
  "video": MediaType.VIDEO
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}

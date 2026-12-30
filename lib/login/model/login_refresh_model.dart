import 'dart:convert';

LoginRefreshModel loginRefreshModelFromJson(String str) => LoginRefreshModel.fromMap(json.decode(str));

String loginRefreshModelToJson(LoginRefreshModel data) => json.encode(data.toMap());

class LoginRefreshModel {
  String? accessToken;
  String? refreshToken;

  LoginRefreshModel({
    this.accessToken,
    this.refreshToken,
  });

  factory LoginRefreshModel.fromMap(Map<String, dynamic> json) => LoginRefreshModel(
    accessToken: json["accessToken"],
    refreshToken: json["refreshToken"],
  );

  Map<String, dynamic> toMap() => {
    "accessToken": accessToken,
    "refreshToken": refreshToken,
  };
}

import 'package:hive/hive.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@HiveType(typeId: 0)
@JsonSerializable()
class UserModel {
  @HiveField(0)
  final int? id;

  @HiveField(1)
  final String? phone;

  @HiveField(2)
  final String? token;

  UserModel({this.id, this.phone, this.token});

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  UserModel copyWith({int? id, String? phone, String? token}) {
    return UserModel(
      id: id ?? this.id,
      phone: phone ?? this.phone,
      token: token ?? this.token,
    );
  }

  @override
  String toString() {
    return 'UserModel(id: $id, phone: $phone, token: $token)';
  }
}

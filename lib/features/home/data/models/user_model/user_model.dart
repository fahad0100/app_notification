import 'package:flutter_application_7/features/home/domain/entities/home_entity.dart';
import 'package:flutter_application_7/features/home/domain/entities/user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  @JsonSerializable(fieldRename: .snake)
  const factory UserModel({
    required String id,
    required String name,
    required DateTime createdAt,
    required String notificationId,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, Object?> json) =>
      _$UserModelFromJson(json);
}

extension UserModelMapper on UserModel {
  UserEntity toEntity() {
    return UserEntity(
      id: id,
      name: name,
      createdAt: createdAt,
      notificationId: notificationId,
    );
  }
}

import 'package:flutter_application_7/features/login/domain/entities/login_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'login_model.freezed.dart';
part 'login_model.g.dart';

@freezed
abstract class LoginModel with _$LoginModel {
  const factory LoginModel({required bool isSuccessLogin}) = _LoginModel;

  factory LoginModel.fromJson(Map<String, Object?> json) =>
      _$LoginModelFromJson(json);
}

extension LoginModelMapper on LoginModel {
  LoginEntity toEntity() {
    return LoginEntity(isSuccessLogin: isSuccessLogin);
  }
}

import 'package:flutter_application_7/features/loading/domain/entities/loading_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'loading_model.freezed.dart';
part 'loading_model.g.dart';

@freezed
abstract class LoadingModel with _$LoadingModel {
  const factory LoadingModel({required bool isLogin}) = _LoadingModel;

  factory LoadingModel.fromJson(Map<String, Object?> json) =>
      _$LoadingModelFromJson(json);
}

extension LoadingModelMapper on LoadingModel {
  LoadingEntity toEntity() {
    return LoadingEntity(isLogin: isLogin);
  }
}

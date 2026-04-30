import 'package:flutter_application_7/features/home/domain/entities/user_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/home/domain/entities/home_entity.dart';
import 'package:flutter_application_7/features/home/domain/repositories/home_repository_domain.dart';

@lazySingleton
class HomeUseCase {
  final HomeRepositoryDomain _repositoryData;

  HomeUseCase(this._repositoryData);

  Future<Result<HomeEntity, Failure>> sendNotification({
    required String title,
    required String content,
    required List<String> externalUserIds,
  }) async {
    return await _repositoryData.sendNotification(
      title: title,
      content: content,
      externalUserIds: externalUserIds,
    );
  }

  Future<Result<List<UserEntity>, Failure>> loadUsers() async {
    return await _repositoryData.loadUsers();
  }
}

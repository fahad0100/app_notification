import 'package:flutter_application_7/features/home/data/models/user_model/user_model.dart';
import 'package:flutter_application_7/features/home/domain/entities/user_entity.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:flutter_application_7/core/errors/network_exceptions.dart';
import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/home/domain/entities/home_entity.dart';

import 'package:flutter_application_7/features/home/data/datasources/home_remote_data_source.dart';
import 'package:flutter_application_7/features/home/data/models/home_model/home_model.dart';
import 'package:flutter_application_7/features/home/domain/repositories/home_repository_domain.dart';

@LazySingleton(as: HomeRepositoryDomain)
class HomeRepositoryData implements HomeRepositoryDomain {
  final BaseHomeRemoteDataSource remoteDataSource;

  HomeRepositoryData(this.remoteDataSource);

  @override
  Future<Result<HomeEntity, Failure>> sendNotification({
    required String title,
    required String content,
    required List<String> externalUserIds,
  }) async {
    try {
      final response = await remoteDataSource.sendNotification(
        title: title,
        content: content,
        externalUserIds: externalUserIds,
      );
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }

  @override
  Stream<Result<List<UserEntity>, Failure>> loadUsers() {
    return remoteDataSource
        .loadUsers()
        .map<Result<List<UserEntity>, Failure>>((data) {
          print("😳😳");
          final user = data.map((userModel) => userModel.toEntity()).toList();

          return Success(user);
        })
        .handleError((onError) {
          print("😭 ${onError}");
          return Error(FailureExceptions.getException(onError));
        });
  }
}

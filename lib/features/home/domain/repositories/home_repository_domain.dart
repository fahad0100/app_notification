import 'package:flutter_application_7/features/home/domain/entities/user_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/home/domain/entities/home_entity.dart';

abstract class HomeRepositoryDomain {
  Future<Result<HomeEntity, Failure>> sendNotification({
    required String title,
    required String content,
    required List<String> externalUserIds,
  });

  Stream<Result<List<UserEntity>, Failure>> loadUsers();
}

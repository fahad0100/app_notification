import 'package:multiple_result/multiple_result.dart';
import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/login/domain/entities/login_entity.dart';

abstract class LoginRepositoryDomain {
  Future<Result<LoginEntity, Failure>> getLogin({
    required String email,
    required String password,
    required String name,
  });
}

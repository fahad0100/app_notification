import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/login/domain/entities/login_entity.dart';
import 'package:flutter_application_7/features/login/domain/repositories/login_repository_domain.dart';

@lazySingleton
class LoginUseCase {
  final LoginRepositoryDomain _repositoryData;

  LoginUseCase(this._repositoryData);

  Future<Result<LoginEntity, Failure>> getLogin({
    required String email,
    required String password,
    required String name,
  }) async {
    return _repositoryData.getLogin(
      email: email,
      password: password,
      name: name,
    );
  }
}

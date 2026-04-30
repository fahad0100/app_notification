import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:flutter_application_7/core/errors/network_exceptions.dart';
import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/login/domain/entities/login_entity.dart';

import 'package:flutter_application_7/features/login/data/datasources/login_remote_data_source.dart';
import 'package:flutter_application_7/features/login/data/models/login_model.dart';
import 'package:flutter_application_7/features/login/domain/repositories/login_repository_domain.dart';

@LazySingleton(as: LoginRepositoryDomain)
class LoginRepositoryData implements LoginRepositoryDomain {
  final BaseLoginRemoteDataSource remoteDataSource;

  LoginRepositoryData(this.remoteDataSource);

  @override
  Future<Result<LoginEntity, Failure>> getLogin({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final response = await remoteDataSource.getLogin(
        email: email,
        password: password,
        name: name,
      );
      return Success(response.toEntity());
    } on Failure catch (error) {
      return Error(error);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}

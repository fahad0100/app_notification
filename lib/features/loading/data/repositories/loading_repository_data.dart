import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:flutter_application_7/core/errors/network_exceptions.dart';
import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/loading/domain/entities/loading_entity.dart';

import 'package:flutter_application_7/features/loading/data/datasources/loading_remote_data_source.dart';
import 'package:flutter_application_7/features/loading/data/models/loading_model.dart';
import 'package:flutter_application_7/features/loading/domain/repositories/loading_repository_domain.dart';

@LazySingleton(as: LoadingRepositoryDomain)
class LoadingRepositoryData implements LoadingRepositoryDomain {
  final BaseLoadingRemoteDataSource remoteDataSource;

  LoadingRepositoryData(this.remoteDataSource);

  @override
  Future<Result<LoadingEntity, Failure>> startLoading() async {
    try {
      final response = await remoteDataSource.startLoading();

      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}

import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/loading/domain/entities/loading_entity.dart';
import 'package:flutter_application_7/features/loading/domain/repositories/loading_repository_domain.dart';

@lazySingleton
class LoadingUseCase {
  final LoadingRepositoryDomain _repositoryData;

  LoadingUseCase(this._repositoryData);

  Future<Result<LoadingEntity, Failure>> startLoading() async {
    return _repositoryData.startLoading();
  }
}

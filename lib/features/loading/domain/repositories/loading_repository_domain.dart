import 'package:multiple_result/multiple_result.dart';
import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/loading/domain/entities/loading_entity.dart';

abstract class LoadingRepositoryDomain {
  Future<Result<LoadingEntity, Failure>> startLoading();
}

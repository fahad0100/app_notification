// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:flutter_application_7/core/services/local_keys_service.dart'
    as _i526;
import 'package:flutter_application_7/features/loading/data/datasources/loading_remote_data_source.dart'
    as _i788;
import 'package:flutter_application_7/features/loading/data/repositories/loading_repository_data.dart'
    as _i164;
import 'package:flutter_application_7/features/loading/domain/repositories/loading_repository_domain.dart'
    as _i1072;
import 'package:flutter_application_7/features/loading/domain/use_cases/loading_use_case.dart'
    as _i585;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initLoading({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i788.BaseLoadingRemoteDataSource>(
      () => _i788.LoadingRemoteDataSource(
        gh<_i526.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i1072.LoadingRepositoryDomain>(
      () =>
          _i164.LoadingRepositoryData(gh<_i788.BaseLoadingRemoteDataSource>()),
    );
    gh.lazySingleton<_i585.LoadingUseCase>(
      () => _i585.LoadingUseCase(gh<_i1072.LoadingRepositoryDomain>()),
    );
    return this;
  }
}

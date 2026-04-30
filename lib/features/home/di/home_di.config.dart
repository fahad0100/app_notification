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
import 'package:flutter_application_7/features/home/data/datasources/home_remote_data_source.dart'
    as _i567;
import 'package:flutter_application_7/features/home/data/repositories/home_repository_data.dart'
    as _i710;
import 'package:flutter_application_7/features/home/domain/repositories/home_repository_domain.dart'
    as _i622;
import 'package:flutter_application_7/features/home/domain/use_cases/home_use_case.dart'
    as _i518;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initHome({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i567.BaseHomeRemoteDataSource>(
      () => _i567.HomeRemoteDataSource(
        gh<_i526.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i622.HomeRepositoryDomain>(
      () => _i710.HomeRepositoryData(gh<_i567.BaseHomeRemoteDataSource>()),
    );
    gh.lazySingleton<_i518.HomeUseCase>(
      () => _i518.HomeUseCase(gh<_i622.HomeRepositoryDomain>()),
    );
    return this;
  }
}

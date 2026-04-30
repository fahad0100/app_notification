import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_application_7/core/services/local_keys_service.dart';
import 'package:flutter_application_7/features/loading/data/models/loading_model.dart';
import 'package:flutter_application_7/core/errors/network_exceptions.dart';

abstract class BaseLoadingRemoteDataSource {
  Future<LoadingModel> startLoading();
}

@LazySingleton(as: BaseLoadingRemoteDataSource)
class LoadingRemoteDataSource implements BaseLoadingRemoteDataSource {
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;

  LoadingRemoteDataSource(this._localKeysService, this._supabase);

  @override
  Future<LoadingModel> startLoading() async {
    try {
      if (_supabase.auth.currentUser?.id == null) {
        return LoadingModel(isLogin: false);
      }

      if (_supabase.auth.currentSession!.isExpired) {
        await _supabase.auth.refreshSession(
          _supabase.auth.currentSession!.refreshToken,
        );

        return LoadingModel(isLogin: true);
      }

      return LoadingModel(isLogin: true);
    } catch (error) {
      throw FailureExceptions.getException(error);
    }
  }
}

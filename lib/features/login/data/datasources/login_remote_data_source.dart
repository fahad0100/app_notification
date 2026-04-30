import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_application_7/core/services/local_keys_service.dart';
import 'package:flutter_application_7/features/login/data/models/login_model.dart';
import 'package:flutter_application_7/core/errors/network_exceptions.dart';
import 'package:uuid/uuid.dart';

abstract class BaseLoginRemoteDataSource {
  Future<LoginModel> getLogin({
    required String email,
    required String password,
    required String name,
  });
}

@LazySingleton(as: BaseLoginRemoteDataSource)
class LoginRemoteDataSource implements BaseLoginRemoteDataSource {
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;

  LoginRemoteDataSource(this._localKeysService, this._supabase);

  @override
  Future<LoginModel> getLogin({
    required String email,
    required String password,
    required String name,
  }) async {
    await _supabase.auth.signUp(password: password, email: email).then((
      value,
    ) async {
      final Uuid uuid = Uuid();
      final String notificationId = uuid.v4();
      //after sign up
      await Future.wait([
        //add data profile in table user with specific id and notification id
        _supabase.from("users").insert({
          "id": value.user!.id,
          "name": name,
          "auth_id": value.user!.id,
          "notification_id": notificationId,
        }).select(),
        //then login to onesignal with this id
        OneSignal.login(notificationId),
      ]);
    });
    return LoginModel(isSuccessLogin: true);
  }
}

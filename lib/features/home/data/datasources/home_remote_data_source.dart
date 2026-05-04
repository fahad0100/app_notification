import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/home/data/models/user_model/user_model.dart';
import 'package:flutter_application_7/features/home/domain/entities/home_entity.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_application_7/core/services/local_keys_service.dart';
import 'package:flutter_application_7/features/home/data/models/home_model/home_model.dart';
import 'package:flutter_application_7/core/errors/network_exceptions.dart';

abstract class BaseHomeRemoteDataSource {
  Future<HomeModel> sendNotification({
    required String title,
    required String content,
    required List<String> externalUserIds,
  });

  Stream<List<UserModel>> loadUsers();
}

@LazySingleton(as: BaseHomeRemoteDataSource)
class HomeRemoteDataSource implements BaseHomeRemoteDataSource {
  final SupabaseClient _supabase;
  final LocalKeysService _localKeysService;

  HomeRemoteDataSource(this._localKeysService, this._supabase);

  @override
  Future<HomeModel> sendNotification({
    required String title,
    required String content,
    required List<String> externalUserIds,
  }) async {
    try {
      print("------- here i am -----");
      await _supabase.functions.invoke(
        'send_notification',
        body: {
          "contents": {"ar": content, "en": content},
          "subtitle": {"ar": title, "en": title},
          "external_id": externalUserIds,
        },
      );

      return HomeModel(id: 1, firstName: "Last Name", lastName: "First Name");
    } catch (error) {
      print(error);
      throw FailureExceptions.getException(error);
    }
  }

  @override
  Stream<List<UserModel>> loadUsers() {
    return _supabase
        .from("users")
        .stream(primaryKey: ['id'])
        .order('created_at')
        .map(
          (data) => data.map((user) {
            print("😳");
            return UserModel.fromJson(user);
          }).toList(),
        );
  }
}

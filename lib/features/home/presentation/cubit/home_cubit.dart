import 'package:flutter_application_7/core/errors/failure.dart';
import 'package:flutter_application_7/features/home/domain/entities/user_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_7/features/home/domain/use_cases/home_use_case.dart';
import 'package:flutter_application_7/features/home/presentation/cubit/home_state.dart';
import 'package:multiple_result/src/result.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeUseCase _homeUseCase;

  HomeCubit(this._homeUseCase) : super(HomeInitialState()) {
    loadedUser();
  }

  Stream<Result<List<UserEntity>, Failure>> testStream() {
    return _homeUseCase.loadUsers();
  }

  Future<void> loadedUser() async {
    print("Start error");
    _homeUseCase.loadUsers().listen((dataStream) {
      dataStream.when(
        (success) {
          print("----1-1-1--1-1-1success-1-1-1-1-1-1");
          emit(HomeSuccessState(users: success));
        },
        (whenError) {
          print("here error");
          emit(HomeErrorState(message: whenError.message));
        },
      );
    });
  }

  Future<void> sendNotification({
    required String title,
    required String content,
    required List<String> externalUserIds,
  }) async {
    final result = await _homeUseCase.sendNotification(
      title: title,
      content: content,
      externalUserIds: externalUserIds,
    );
    result.when(
      (success) {
        //here is when success result
      },
      (whenError) {
        //here is when error result
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}

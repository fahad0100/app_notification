import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_7/features/home/domain/use_cases/home_use_case.dart';
import 'package:flutter_application_7/features/home/presentation/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeUseCase _homeUseCase;

  HomeCubit(this._homeUseCase) : super(HomeInitialState()) {
    loadedUser();
  }

  Future<void> loadedUser() async {
    _homeUseCase.loadUsers().listen((value) async {
      print("here cubit");
      await value.when(
        (success) {
          print("here success");
          emit(HomeSuccessState(users: success));
        },
        (whenError) {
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

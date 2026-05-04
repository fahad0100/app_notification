import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_7/features/loading/domain/use_cases/loading_use_case.dart';
import 'package:flutter_application_7/features/loading/presentation/cubit/loading_state.dart';

class LoadingCubit extends Cubit<LoadingState> {
  final LoadingUseCase _loadingUseCase;

  LoadingCubit(this._loadingUseCase) : super(LoadingInitialState()) {
    getLoadingMethod();
  }

  Future<void> getLoadingMethod() async {
    final result = await _loadingUseCase.startLoading();
    result.when(
      (success) {
        print(success);
        emit(LoadingSuccessState(isLogin: success.isLogin));
      },
      (whenError) {
        emit(LoadingErrorState(message: whenError.message));
      },
    );
  }

  @override
  Future<void> close() {
    //here is when close cubit
    return super.close();
  }
}

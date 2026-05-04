import 'package:flutter/material.dart';
import 'package:flutter_application_7/core/extensions/context_extensions.dart';
import 'package:flutter_application_7/core/navigation/routers.dart';
import 'package:flutter_application_7/core/widgets/loading_widget.dart';
import 'package:flutter_application_7/features/loading/presentation/cubit/loading_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_7/features/loading/presentation/cubit/loading_cubit.dart';
import 'package:go_router/go_router.dart';

class LoadingFeatureScreen extends StatelessWidget {
  const LoadingFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<LoadingCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Loading Feature Screen')),
      body: BlocListener<LoadingCubit, LoadingState>(
        listener: (context, state) {
          switch (state) {
            case LoadingSuccessState _:
              if (state.isLogin) {
                print("here i am");
                context.go(Routes.home);
              } else {
                context.go(Routes.login);
              }

              break;
            case LoadingErrorState _:
              context.showSnackBar(state.message, isError: true);
              context.go(Routes.login);
              break;
            default:
              context.go(Routes.login);
          }
        },
        child: Center(child: LoadingWidget()),
      ),
    );
  }
}

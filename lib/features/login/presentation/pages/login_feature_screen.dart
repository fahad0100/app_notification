import 'package:flutter/material.dart';
import 'package:flutter_application_7/core/extensions/context_extensions.dart';
import 'package:flutter_application_7/core/navigation/routers.dart';
import 'package:flutter_application_7/core/widgets/field_custom.dart';
import 'package:flutter_application_7/features/login/presentation/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_7/features/login/presentation/cubit/login_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';

class LoginFeatureScreen extends HookWidget {
  const LoginFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<LoginCubit>();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final nameController = useTextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Login Feature Screen')),
      body: BlocListener<LoginCubit, LoginState>(
        listener: (context, state) {
          context.hideLoading();
          switch (state) {
            case LoginLoadingState _:
              context.showLoading();
              break;
            case LoginSuccessState _:
              context.go(Routes.home);
              break;
            case LoginErrorState _:
              context.showSnackBar(state.message, isError: true);
              break;
            default:
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            spacing: 16,
            children: [
              FieldCustom(
                controller: nameController,
                label: "Full Name",
                hintText: "Full name",
                prefixIcon: Icon(Icons.person),
                isBoxField: false,
              ),
              FieldCustom(
                controller: emailController,
                prefixIcon: Icon(Icons.email),
                label: "Email",
                hintText: "Email",
              ),
              FieldCustom(
                controller: passwordController,
                prefixIcon: Icon(Icons.lock),
                label: "Password",
                hintText: "Password",
                activeOnTapShowPassword: true,
              ),
              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    await cubit.getLoginMethod(
                      email: emailController.text,
                      password: passwordController.text,
                      name: nameController.text,
                    );
                  },
                  child: Text("Login"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

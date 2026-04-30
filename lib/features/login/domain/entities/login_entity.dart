import 'package:equatable/equatable.dart';

class LoginEntity extends Equatable {
  final bool isSuccessLogin;

  const LoginEntity({required this.isSuccessLogin});

  @override
  List<Object?> get props => [isSuccessLogin];
}

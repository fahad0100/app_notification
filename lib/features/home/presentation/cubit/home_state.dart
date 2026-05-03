import 'package:equatable/equatable.dart';
import 'package:flutter_application_7/features/home/domain/entities/user_entity.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitialState extends HomeState {}

class HomeSuccessState extends HomeState {
  final List<UserEntity> users;
  const HomeSuccessState({required this.users});
  @override
  List<Object?> get props => [users];
}

class HomeErrorState extends HomeState {
  final String message;
  const HomeErrorState({required this.message});
  @override
  List<Object?> get props => [message];
}

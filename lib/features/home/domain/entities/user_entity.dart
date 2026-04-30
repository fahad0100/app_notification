import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final DateTime createdAt;
  final String notificationId;

  const UserEntity({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.notificationId,
  });

  @override
  List<Object?> get props => [id, name, createdAt, notificationId];
}

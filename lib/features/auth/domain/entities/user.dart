import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String phoneNumber;
  final String fullName;

  const User({
    required this.id,
    required this.phoneNumber,
    required this.fullName,
  });

  @override
  List<Object?> get props => [id, phoneNumber, fullName];
}

import '../../domain/entities/user.dart';

class AuthModel extends User {
  const AuthModel({
    required super.id,
    required super.phoneNumber,
    required super.fullName,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      id: json['id'],
      phoneNumber: json['phone_number'],
      fullName: json['full_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phone_number': phoneNumber,
      'full_name': fullName,
    };
  }
}

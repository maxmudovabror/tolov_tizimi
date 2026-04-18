import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String phoneNumber, String password);
  Future<User> register(String fullName, String phoneNumber, String password);
  Future<void> logout();
  Future<bool> isAuthenticated();
}

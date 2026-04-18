import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/auth_model.dart';

class MockAuthRepositoryImpl implements AuthRepository {
  bool _isLoggedIn = false;

  @override
  Future<User> login(String phoneNumber, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _isLoggedIn = true;
    return const AuthModel(
      id: '1',
      phoneNumber: '901234567',
      fullName: 'Abror',
    );
  }

  @override
  Future<User> register(String fullName, String phoneNumber, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _isLoggedIn = true;
    return AuthModel(
      id: '2',
      phoneNumber: phoneNumber,
      fullName: fullName,
    );
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _isLoggedIn = false;
  }

  @override
  Future<bool> isAuthenticated() async {
    return _isLoggedIn;
  }
}

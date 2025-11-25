import 'package:injectable/injectable.dart';

abstract class AuthService {
  Future<bool> login(String username, String password);
  Future<void> logout();
}

@Singleton(as: AuthService, env: [Environment.dev])
class DevAuthService implements AuthService {
  @override
  Future<bool> login(String username, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Dev environment: accept any non-empty password for admin
    return username == 'admin' && password.isNotEmpty;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
  }
}

@Singleton(as: AuthService, env: [Environment.prod])
class ProdAuthService implements AuthService {
  @override
  Future<bool> login(String username, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Prod environment: strict credentials
    const expectedUser = 'admin';
    const expectedPass = 'password';

    return username == expectedUser && password == expectedPass;
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}

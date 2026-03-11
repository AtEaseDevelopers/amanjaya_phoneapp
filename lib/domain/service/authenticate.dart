import 'package:ice/domain/model/account.dart';

abstract class IAuthenticate {
  Future<bool> login(String username, String password);

  Future<bool> logout();

  Future<bool> isLogin();

  Future<String> getUserToken();

  Future<Account> getAccountInfo();
}

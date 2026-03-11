import 'package:flutter_one/dependency/utility_manager.dart';
import 'package:ice/domain/model/account.dart';
import 'package:ice/domain/service/authenticate.dart';
import 'package:ice/entity/post_login_entity.dart';
import 'package:ice/entity/post_logout_entity.dart';

class AuthenticateImpl extends IAuthenticate {
  @override
  Future<String> getUserToken() async {
    return await utils.storage.readString("token");
  }

  @override
  Future<bool> isLogin() async {
    String token = await getUserToken();
    if (utils.strings.isNullOrEmpty(token)) {
      return false;
    }
    return true;
  }

  @override
  Future<bool> login(String username, String password) async {
    PostLoginEntity entity = PostLoginEntity();
    PostLoginResponse response = await entity.execute(PostLoginRequest(username: username, password: password));
    String? token = response.driver?.session;

    if (utils.strings.isNullOrEmpty(token) == false) {
      await utils.storage.saveString("account", "${response.driver?.id}:${response.driver?.name}");
      await utils.storage.saveString("token", token!);
      return true;
    }
    return false;
  }

  @override
  Future<bool> logout() async {
    PostLogoutEntity entity = PostLogoutEntity();
    await entity.execute(null);
    await utils.storage.deleteKey("account");
    await utils.storage.deleteKey("token");
    return true;
  }

  @override
  Future<Account> getAccountInfo() async {
    String account = await utils.storage.readString("account");
    List<String> accountInfo = account.split(":");
    return Account(id: accountInfo[0], name: accountInfo[1]);
  }
}

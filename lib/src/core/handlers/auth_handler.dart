import 'package:edriver_updated/src/core/services/local_db_service/shared_preferences.dart';
import 'package:edriver_updated/src/core/services/registry_service/di.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/screens/login_screen.dart';

import '../../modules/user/authentication/data/dto/sign_in_dto.dart';

class AuthHandler {
  AuthHandler._instance();
  static final AuthHandler ref = AuthHandler._instance();

  // factory AuthHandler() => ref;
  User? user;
  String? acessToken;
  bool didLogOut = false;
  String? userRole;

  Prefs prefs = locator<Prefs>();
  Future<bool> get isLoggedIn async {
    try {
      String? token = await prefs.fetchToken();
      return token != null;
    } catch (e) {
      rethrow;
    }
  }

  // Future<void> setupUser(User? user, bool isRemember) async {
  //   this.user = user;
  //   if (isRemember) {
  //     await prefs.storeUser(user);
  //   }
  //   didLogOut = false;
  // }
  Future<void> setupUser(User? user, bool isRemember) async {
    this.user = user;
    if (isRemember) {
      await prefs.storeUser(user);
      await prefs.storeUserRole(user?.role);
      appPrint('User role stored: ${user?.role}');
    }
    didLogOut = false;
  }

  Future<void> storeToken(String? acessToken, bool isRemember) async {
    this.acessToken = acessToken;
    if (isRemember) {
      await prefs.storeToken(acessToken);
    }
  }

  Future<void> init() async {
    try {
      didLogOut = false;
      user = await prefs.fetchUser();
      acessToken = await prefs.fetchToken();
      userRole = await prefs.fetchUserRole();

      appPrint('[User]: $user');
      appPrint('[AccessToken]: $acessToken');
      appPrint('[UserRole]: $userRole');
    } catch (e) {
      appPrint(e);
    }
  }

  void resetAuth() {
    didLogOut = false;
  }

  // Future<void> logout() async {
  //   /// UseCase [didLogOut]: Avoid re-logouts on multiple Ghost login attempts.
  //   try {
  //     if (didLogOut) return;
  //     await prefs.deleteUser();
  //     await prefs.deleteToken();

  //     didLogOut = true;
  //     AppRouter.pushReplacement(LoginPage);
  //   } catch (e) {
  //     appPrint(e);
  //   }
  // }
  Future<void> logout() async {
    try {
      if (didLogOut) return;
      await prefs.deleteUser();
      await prefs.deleteToken();
      await prefs.deleteUserRole(); 
      didLogOut = true;
      AppRouter.pushReplacement(const LoginPage());
    } catch (e) {
      appPrint(e);
    }
  }
}

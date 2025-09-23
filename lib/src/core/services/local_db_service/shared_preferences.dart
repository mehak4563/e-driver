
import 'dart:convert';

import 'package:edriver_updated/src/core/services/registry_service/di.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/job_model.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../modules/user/authentication/data/dto/sign_in_dto.dart';

class Prefs {

  ///
  /// Pref Keys
  ///
  static const String _kUser = "booking";
  //static const String _kUserSecrets = "userSecrets";
  static const String kUserRole = "userRole";
    static const String kAccessToken = "accessToken";
    static const String _kJobs = "jobRequests";



  final _secureStorage = locator<FlutterSecureStorage>();


  
  Future<void> store(String key, String value) async {
    await _secureStorage.write(key: key, value: value);
  }

  Future<String?> read(String key) async {
    return await _secureStorage.read(key: key);
  }

  Future<void> delete(String key) async {
    await _secureStorage.delete(key: key);
  }

  ///
  /// Here we manage app configs
  ///
  Future<void> storeToken(String? token) async {
    try {
      await store(kAccessToken, token!);
    } catch (e) {
      appPrint('Failed to store token');
    }
  }

  Future<String?> fetchToken() async {
    try {
      return await read(kAccessToken);
    } catch (e) {
      throw ('Token not found');
    }
  }

  Future<void> deleteToken() async {
    try {
      await delete(kAccessToken);
    } catch (e) {
      appPrint('Failed to delete token');
    }
  }

  Future<void> storeUser(User? user) async {
    try {
      await store(_kUser, jsonEncode(user));
    } catch (e) {
      appPrint('User found null');
    }
  }

  Future<User?> fetchUser() async {
    try {
      String? user = await read(_kUser);
      return User.fromJson(jsonDecode(user!));
    } catch (e) {
      throw ('User not found');
    }
  }

  Future<void> deleteUser() async {
    try {
      await _secureStorage.delete(key: _kUser);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> clearStorage() async {
    await _secureStorage.deleteAll();
  }
  Future<void> storeUserRole(String? role) async {
  try {
    await store(kUserRole, role ?? 'user');
  } catch (e) {
    appPrint('Failed to store user role');
  }
}

Future<String?> fetchUserRole() async {
  try {
    return await read(kUserRole);
  } catch (e) {
    appPrint('Failed to fetch user role');
    return null;
  }
}

Future<void> deleteUserRole() async {
  try {
    await delete(kUserRole);
  } catch (e) {
    appPrint('Failed to delete user role');
  }
}
Future<void> storeJobRequests(List<JobModel> jobs) async {
  try {
    final jobsJson = jobs.map((job) => job.toJson()).toList();
    await store(_kJobs, jsonEncode(jobsJson));
  } catch (e) {
    appPrint('Failed to store job requests: $e');
  }
}

Future<List<JobModel>> fetchJobRequests() async {
  try {
    final data = await read(_kJobs);
    if (data == null) return [];
    final List decoded = jsonDecode(data);
    return decoded.map((e) => JobModel.fromJson(e)).toList();
  } catch (e) {
    appPrint('Failed to fetch job requests: $e');
    return [];
  }
}
}

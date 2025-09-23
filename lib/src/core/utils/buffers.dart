
// mixin Bufferss on ChangeNotifier{}
// here we use on because changeNotifier is already mixin
import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/core/exceptions/exceptions.dart';
import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:flutter/material.dart';

mixin Buffers on ChangeNotifier {
  List<String> buffers = [];

  addLoader(String id) {
    buffers.add(id);
    debugPrint('Buffer added: $id');
    notifyListeners();
  }

  removeLoader(String id) {
    buffers.remove(id);
    debugPrint('Buffer remove: $id');
    notifyListeners();
  }

  bool hasLoader(String id) {
    return buffers.contains(id);
  }

  @protected
  Future<void> executeAPI({
    bool isAuth = false,
    bool showPromt = true,
    required String apiEndPoint,
    required Future<void> Function() onSuccess,
    Future<void> Function(Object)? onError,
    Future<void> Function()? onFinally,
  }) async {
    if (hasLoader(apiEndPoint)) return;
    try {
      addLoader(apiEndPoint);
      await onSuccess();
    } on UnAuthException {
      if (!isAuth) {
        AuthHandler.ref.logout();
      }
    } catch (e) {
      appPrint(e.runtimeType);
      if (showPromt) {
        Prompts.showMaterialBanner(e.toString(), color: AppColors.eventRed);
      }
      await onError?.call(e);
    } finally {
      removeLoader(apiEndPoint);
      await onFinally?.call();
    }
  }
}

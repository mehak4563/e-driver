import 'dart:developer';

import 'package:flutter/foundation.dart';

appPrint(message) {
  if (kDebugMode) {
    print("E-Driver => $message \n\n");
  }
}

appLog(message) {
  if (kDebugMode) {
    log("E-Driver => $message\n\n");
  }
}

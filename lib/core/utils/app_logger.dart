import 'package:flutter/foundation.dart';

void appLog(String message, String from) {
  if (kDebugMode) {
    final time = DateTime.now().toIso8601String();
    debugPrint('[$time][$from] $message');
  }
}
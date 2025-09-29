import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:firebase_core/firebase_core.dart';

class FirebaseInit {
  static Future<void> init() async {
    try {
      // Для web/desktop можно инициализировать без options, если есть generated options.
      // Если файла с options нет, пробуем дефолтную инициализацию.
      await Firebase.initializeApp();
    } catch (e) {
      if (kDebugMode) {
        // В debug режиме безопасно продолжим без Firebase
        // (актуально до выполнения flutterfire configure)
        // ignore: avoid_print
        print('Firebase init skipped: $e');
      }
    }
  }
}



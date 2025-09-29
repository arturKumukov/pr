import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  final FirebaseAuth _auth;
  User? _user;
  bool _isPro = false; // TODO: заменить интеграцией RevenueCat/Firestore

  AuthProvider(this._auth) {
    _auth.authStateChanges().listen((u) {
      _user = u;
      // Здесь можно подтягивать признаки подписки пользователя
      notifyListeners();
    });
  }

  User? get user => _user;
  bool get isAuthenticated => _user != null;
  bool get isPro => _isPro;

  void setPro(bool value) {
    if (_isPro == value) return;
    _isPro = value;
    notifyListeners();
  }
}



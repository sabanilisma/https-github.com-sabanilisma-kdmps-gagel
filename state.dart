import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  int? _griyaId = 1;
  int? get griyaId => _griyaId;

  void setGriya(int? id) { _griyaId = id; notifyListeners(); }

  int? _userId;
  String? _role;
  String? get role => _role;

  void setUser({required int id, required String role}) { _userId = id; _role = role; notifyListeners(); }
  void logout() { _userId = null; _role = null; notifyListeners(); }
}

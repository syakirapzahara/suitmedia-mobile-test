import 'package:flutter/foundation.dart';

class UserSessionProvider extends ChangeNotifier {
  String _name = '';
  String? _selectedUserName;

  String get name => _name;
  String? get selectedUserName => _selectedUserName;

  void setName(String value) {
    _name = value.trim();
    notifyListeners();
  }

  void setSelectedUserName(String fullName) {
    _selectedUserName = fullName;
    notifyListeners();
  }
}

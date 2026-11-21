import 'package:flutter/foundation.dart';
import '../../data/models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel _currentUser = const UserModel(
    id: 1,
    name: 'Gede Sutrisna',
    email: 'user@mkarya.local',
    phone: '081234567890',
    role: UserRole.client,
  );

  UserModel get currentUser => _currentUser;
  bool get isFreelancer => _currentUser.role == UserRole.freelancer;

  void toggleRole() {
    _currentUser = _currentUser.copyWith(
      role: _currentUser.role == UserRole.client
          ? UserRole.freelancer
          : UserRole.client,
    );
    notifyListeners();
  }
}

import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _currentUser;
  final Map<String, UserModel> _registeredUsers = {};

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isOwner => _currentUser?.role == UserRole.owner;

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (email.isEmpty || password.isEmpty) return false;

    if (_registeredUsers.containsKey(email)) {
      _currentUser = _registeredUsers[email];
    } else {
      _currentUser = UserModel(
        id: 'user-1',
        nama: email.split('@').first,
        email: email,
        role: UserRole.user,
        preferensi: {
          'kategori': 'Tenang / Kerja',
          'kisaranHarga': 'Sedang (Rp25rb-50rb)',
          'fasilitas': ['Wi-Fi', 'Stop Kontak'],
        },
        daftarFavorit: ['cafe-1'],
      );
    }
    notifyListeners();
    return true;
  }

  Future<bool> register(
    String nama,
    String email,
    String password, {
    UserRole role = UserRole.user,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (nama.isEmpty || email.isEmpty || password.isEmpty) return false;

    final newUser = UserModel(
      id: 'user-${DateTime.now().millisecondsSinceEpoch}',
      nama: nama,
      email: email,
      role: role,
      preferensi: {},
      daftarFavorit: [],
    );
    _registeredUsers[email] = newUser;
    _currentUser = newUser;
    notifyListeners();
    return true;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}

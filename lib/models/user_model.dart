enum UserRole { user, owner }

class UserModel {
  final String id;
  final String nama;
  final String email;
  final UserRole role;
  final Map<String, dynamic> preferensi;
  final List<String> daftarFavorit;

  const UserModel({
    required this.id,
    required this.nama,
    required this.email,
    this.role = UserRole.user,
    this.preferensi = const {},
    this.daftarFavorit = const [],
  });

  UserModel copyWith({
    String? id,
    String? nama,
    String? email,
    UserRole? role,
    Map<String, dynamic>? preferensi,
    List<String>? daftarFavorit,
  }) {
    return UserModel(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      role: role ?? this.role,
      preferensi: preferensi ?? this.preferensi,
      daftarFavorit: daftarFavorit ?? this.daftarFavorit,
    );
  }
}

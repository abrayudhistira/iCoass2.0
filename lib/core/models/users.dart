class UserModel {
  final int id;
  final String username;
  final String notelpon;
  final String tanggalLahir;
  final String jeniskelamin;
  final String? alamat; // Nullable

  UserModel({
    required this.id,
    required this.username,
    required this.notelpon,
    required this.tanggalLahir,
    required this.jeniskelamin,
    this.alamat,
  });

  // Factory method untuk membuat instance dari JSON (Map)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      username: json['username'] as String,
      notelpon: json['notelpon'] as String,
      tanggalLahir: json['tanggal_lahir'] as String,
      jeniskelamin: json['jeniskelamin'] as String,
      alamat: json['alamat'] as String?,
    );
  }
}
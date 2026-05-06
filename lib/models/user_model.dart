class UserModel {
  String name;
  String email;
  String nim;
  String kelas;

  UserModel({
    required this.name,
    required this.email,
    required this.nim,
    required this.kelas,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'nim': nim,
      'kelas': kelas,
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] as String,
      email: json['email'] as String,
      nim: json['nim'] as String,
      kelas: json['kelas'] as String,
    );
  }
}

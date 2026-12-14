class UserModel {
  final String id;
  final String name;
  final String? phone;
  final String? imageUrl;
  final DateTime createdAt;
  final String? email;

  UserModel({
    required this.id,
    required this.name,
    this.phone,
    this.imageUrl,
    this.email,
    required this.createdAt,
  });

  UserModel copyWoth({
    String? id,
    String? name,
    String? phone,
    String? imageUrl,
    String? email,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.id,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      email: email??this.email
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      'name': name,
      'phone': phone,
      'imageUrl': imageUrl,
      'createdAt': createdAt,
      'email':email
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      phone: map['Phone'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      email: map['email']??'',
      createdAt: map['createdAt'] ?? DateTime.now(),
    );
  }
}

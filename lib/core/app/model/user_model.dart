class UserModel {
  final String id;
  final String name;
  final String? phone;
  final String? imageUrl;
  final DateTime createdAt;

  UserModel({required this.id, required this.name, this.phone, this.imageUrl,required this.createdAt});

  UserModel copyWoth({
    String? id,
    String? name,
    String? phone,
    String? imageUrl,
     DateTime? createdAt
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.id,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.id,
      createdAt: createdAt ?? this.createdAt
    );
  }

  Map<String, dynamic> toMap() {
    return {"id": id, 'name': name, 'phone': phone, 'imageUrl': imageUrl,'createdAt':createdAt};
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      phone: map['Phone'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      createdAt: map['createdAt']?? DateTime.now()
    );
  }
}

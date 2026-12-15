import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';

class UserModel {
  final String id;
  final String name;
  final AccountType? role;
  final String? phone;
  final String? imageUrl;
  final DateTime? createdAt;
  final String? email;

  UserModel({
    required this.id,
    required this.name,
    this.role,
    this.phone,
    this.imageUrl,
    this.email,
    this.createdAt,
  });

  UserModel copyWith({
    String? id,
    String? name,
    AccountType? role,
    String? phone,
    String? imageUrl,
    String? email,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.id,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      email: email ?? this.email,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      'name': name,
      'phone': phone,
      'imageUrl': imageUrl,
      'createdAt': createdAt,
      'email': email,
      'role': role?.toString(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      phone: map['Phone'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] != null
          ? AccountType.values.firstWhere((e) => e.toString() == map['role'])
          : null,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
}

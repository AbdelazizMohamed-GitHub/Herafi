import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elBalad_app/core/app/constant/data/app_list.dart';

class UserModel {
  final String id;
  final String name;
  final AccountType? role;
  final String? phone;
  final String? imageUrl;
  final DateTime? createdAt;
  final String? email;

  const UserModel({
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
      name: name ?? this.name,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      email: email ?? this.email,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'phoneNumber': phone, // عشان ServiceProviderModel يقراه
      'imageUrl': imageUrl,
      'email': email,
      'role': (role ?? AccountType.client).name,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: (map['id'] ?? map['uid'] ?? '') as String,
      name: (map['name'] ?? '') as String,
      phone: (map['phone'] ?? map['phoneNumber'] ?? map['Phone']) as String?,
      imageUrl: (map['imageUrl'] ?? map['photoUrl']) as String?,
      email: map['email'] as String?,
      role: parseAccountType(map['role']),
      createdAt: _parseDate(map['createdAt']),
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.tryParse(value);
    if (value is int) return DateTime.fromMillisecondsSinceEpoch(value);
    return null;
  }
}

/// بيقبل "client" و"AccountType.client" (الداتا القديمة)
AccountType? parseAccountType(dynamic value) {
  if (value is! String) return null;
  final clean = value.split('.').last;
  for (final type in AccountType.values) {
    if (type.name == clean) return type;
  }
  return null;
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';

class ServiceProviderModel {
  final String id;
  final String name;
  final String? description;
  final AccountType role;
  final Sector sector;
  final List<String>? jobTitle;
  final String? location;
  final double? latitude;
  final double? longitude;
  final String phoneNumber;
  final String? whatsappNumber;
  final String? imageUrl;
  final double rating;
  final int reviewsCount;
  final DateTime? createdAt;

  const ServiceProviderModel({
    required this.id,
    required this.name,
    this.role = AccountType.provider,
    required this.sector,
    this.jobTitle,
    this.location,
    this.latitude,
    this.longitude,
    required this.phoneNumber,
    this.whatsappNumber,
    this.imageUrl,
    this.rating = 0,
    this.reviewsCount = 0,
    this.createdAt,
    this.description,
  });

  /// للترتيب: لو مفيش تاريخ يتعامل كأنه الأقدم
  DateTime get createdAtOrEpoch =>
      createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);

  ServiceProviderModel copyWith({
    String? id,
    String? name,
    AccountType? role,
    Sector? sector,
    List<String>? jobTitle,
    String? location,
    double? latitude,
    double? longitude,
    String? phoneNumber,
    String? whatsappNumber,
    String? imageUrl,
    double? rating,
    int? reviewsCount,
    DateTime? createdAt,
    String? description,
  }) {
    return ServiceProviderModel(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      sector: sector ?? this.sector,
      jobTitle: jobTitle ?? this.jobTitle,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      whatsappNumber: whatsappNumber ?? this.whatsappNumber,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      createdAt: createdAt ?? this.createdAt,
      description: description ?? this.description,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...toProfileMap(),
      'id': id,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
      'role': role.name,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'sector': sector.name,
    };
  }

  Map<String, dynamic> toProfileMap() {
    return {
      'name': name,

      'jobTitle': jobTitle,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'phoneNumber': phoneNumber,
      'whatsappNumber': whatsappNumber,
      'imageUrl': imageUrl,
      'description': description,
    };
  }

  factory ServiceProviderModel.fromMap(Map<String, dynamic> map) {
    return ServiceProviderModel(
      id: (map['id'] ?? map['uid'] ?? '') as String,
      name: (map['name'] ?? '') as String,
      role: AccountType.values.firstWhere(
        (e) => e.name == map['role'],
        orElse: () => AccountType.provider,
      ),
      sector: Sector.values.firstWhere(
        (e) => e.name == map['sector'],
        orElse: () => Sector.elBald,
      ),
      jobTitle: _parseJobTitle(map['jobTitle']),
      location: map['location'] as String?,
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      phoneNumber: (map['phoneNumber'] ?? '') as String,
      whatsappNumber: (map['whatsappNumber'] ?? '') as String,
      imageUrl: (map['imageUrl'] ?? map['photoUrl']) as String?,
      rating: (map['rating'] as num?)?.toDouble() ?? 0,
      reviewsCount: (map['reviewsCount'] as num?)?.toInt() ?? 0,
      createdAt: _parseDate(map['createdAt']),
      description: map['description'] ?? '',
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is String) return DateTime.tryParse(value);
    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }
    return null;
  }

  static List<String> _parseJobTitle(dynamic value) {
    if (value == null) return [];
    if (value is String) return value.isEmpty ? [] : [value];
    if (value is Iterable) {
      return value.map((e) => e.toString()).toList();
    }
    return [];
  }

  static ServiceProviderModel fake() => ServiceProviderModel(
    id: '1',
    name: 'Abdelaziz Mohamed',
    role: AccountType.provider,
    sector: Sector.elBald,
    jobTitle: ['Flutter Dev'],
    location: 'Elshomot, banha, Qlubia',
    latitude: 37.7749,
    longitude: -122.4194,
    phoneNumber: '+20115301998',
    imageUrl: null,
    rating: 4.9,
    reviewsCount: 10,
    createdAt: DateTime.now(),
  );
}

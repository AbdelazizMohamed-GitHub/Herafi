enum ServiceProviderRole { serviceProvider, user }

class ServiceProviderModel {
  final String id;
  final String name;
  final ServiceProviderRole role;
  final List<String>? jobTitle;
  final String? location;
  final double? latitude;
  final double? longitude;
  final String phoneNumber;
  final String? imageUrl;
  final double rating;
  final int reviewsCount;
  final DateTime createdAt;

  const ServiceProviderModel({
    required this.id,
    required this.name,
    this.role = ServiceProviderRole.serviceProvider,
    this.jobTitle,
    this.location,
    this.latitude,
    this.longitude,
    required this.phoneNumber,
    this.imageUrl,
    this.rating = 0,
    this.reviewsCount = 0,
    required this.createdAt,
  });

  ServiceProviderModel copyWith({
    String? id,
    String? name,
    ServiceProviderRole? role,
    List<String>? jobTitle,
    String? location,
    double? latitude,
    double? longitude,
    String? phoneNumber,
    String? imageUrl,
    double? rating,
    int? reviewsCount,
    DateTime? createdAt,
  }) {
    return ServiceProviderModel(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      jobTitle: jobTitle ?? this.jobTitle,
      location: location ?? this.location,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...toProfileMap(),
      'createdAt': createdAt.toIso8601String(),
      'role': role.name,
      'rating': rating,
      'reviewsCount': reviewsCount,
    };
  }

  Map<String, dynamic> toProfileMap() {
    return {
      'id': id,
      'uid': id,
      'name': name,
      'jobTitle': jobTitle,
      'location': location,
      'latitude': latitude,
      'longitude': longitude,
      'phoneNumber': phoneNumber,
      'imageUrl': imageUrl,
    };
  }

  factory ServiceProviderModel.fromMap(Map<String, dynamic> map) {
    final rawCreatedAt = map['createdAt'];
    return ServiceProviderModel(
      id: map['id'] ?? map['uid'] ?? '',
      name: map['name'] ?? '',
      role: ServiceProviderRole.values.firstWhere(
        (e) => e.name == map['role'],
        orElse: () => ServiceProviderRole.serviceProvider,
      ),
      jobTitle: List<String>.from(map['jobTitle'] ?? []),
      location: map['location'] as String?,
      latitude: (map['latitude'] as num?)?.toDouble(),
      longitude: (map['longitude'] as num?)?.toDouble(),
      phoneNumber: map['phoneNumber'] ?? '',
      imageUrl: map['imageUrl'] ?? map['photoUrl'] ?? '',
      rating: (map['rating'] as num?)?.toDouble() ?? 0,
      reviewsCount: (map['reviewsCount'] as num?)?.toInt() ?? 0,
      createdAt: rawCreatedAt is DateTime
          ? rawCreatedAt
          : DateTime.parse(rawCreatedAt as String),
    );
  }
  static ServiceProviderModel fake() => ServiceProviderModel(
    id: '1',
    name: 'Abdelaziz Mohamed',
    role: ServiceProviderRole.serviceProvider,
    jobTitle: ['Flutter Dev'],
    location: 'Elshomot, banha ,Qlubia',
    latitude: 37.7749,
    longitude: -122.4194,
    phoneNumber: '+20115301998',
    imageUrl: null,
    rating: 4.9,
    reviewsCount: 10,
    createdAt: DateTime.now(),
  );
}

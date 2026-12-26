import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';

class HomeService {
  HomeService({required this.firestore});
  final FirebaseFirestore firestore;

  Future<List<ServiceProviderModel>> getCategoryList({
    required AccountType role,
    required Sector sector,
    required String category,
  }) async {
    Query<Map<String, dynamic>> query = firestore
        .collection('users')
        .where('role', isEqualTo: role.name)
        .where('sector', isEqualTo: sector.name); // ✅ الفلتر الجديد

    if (category != 'الكل') {
      query = query.where('jobTitle', arrayContains: category);
    }

    final snapshot = await query.get();
    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] ??= data['uid'] ?? doc.id;
      data['imageUrl'] ??= data['photoUrl'] ?? '';
      final createdAt = data['createdAt'];
      if (createdAt is Timestamp) {
        data['createdAt'] = createdAt.toDate().toIso8601String();
      }
      return ServiceProviderModel.fromMap(data);
    }).toList();
  }
}

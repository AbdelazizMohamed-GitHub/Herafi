import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';

class HerfaService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<ServiceProviderModel>> getCategoryList({
    required ServiceProviderRole role,
    required String category,
  }) async {
    Query<Map<String, dynamic>> query = _firestore
        .collection('users')
        .where('role', isEqualTo: role.name); 

    if (category != 'الكل') {
      query = query.where('jobTitle', arrayContains: category);
    }

    final snapshot = await query.get();
    return snapshot.docs
        .map((doc) => ServiceProviderModel.fromMap(doc.data()))
        .toList();
  }
}
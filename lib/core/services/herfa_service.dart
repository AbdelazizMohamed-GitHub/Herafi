import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';

class HerfaService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<ServiceProviderModel>> getCategoryList({
    required String category,
  }) async {
    if (category == 'الكل') {
      final snapshot = await _firestore.collection('users').get();
      return snapshot.docs
          .map((doc) => ServiceProviderModel.fromMap(doc.data()))
          .where((herafi) => herafi.role == ServiceProviderRole.herafi)
          .toList();
    } else {
      final snapshot = await _firestore
          .collection('users')
          .where('jobTitle', arrayContains: category)
          .get();
      return snapshot.docs
          .map((doc) => ServiceProviderModel.fromMap(doc.data()))
          .where((herafi) => herafi.role == ServiceProviderRole.herafi)
          .toList();
    }
  }
}

import 'package:herafi_app/core/app/model/service_provider_model.dart';

abstract class SearchRepo {
  List<ServiceProviderModel> searchHerafi({
    required String query,
    required List<ServiceProviderModel> allHerafiList,
    required String selectedCategory,
  });
}

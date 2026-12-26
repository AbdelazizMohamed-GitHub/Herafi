import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/features/home/domin/repo/search_repo.dart';

class SearchRepoImpl implements SearchRepo {
  @override
  List<ServiceProviderModel> searchHerafi({
    required String query,
    required List<ServiceProviderModel> allHerafiList,
    required String selectedCategory,
  }) {
    // Filter the list of ServiceProviderModel based on the search query and selected category
    final filteredList = allHerafiList.where((elBald) {
      final matchesQuery = elBald.name.toLowerCase().contains(
        query.toLowerCase(),
      );
      final matchesCategory =
          selectedCategory == 'الكل' ||
          elBald.jobTitle!.toList().contains(selectedCategory);
      return matchesQuery && matchesCategory;
    }).toList();

    return filteredList;
  }
}

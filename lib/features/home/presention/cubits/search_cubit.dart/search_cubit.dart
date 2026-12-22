import 'package:geolocator/geolocator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elBalad_app/core/app/model/service_provider_model.dart';
import 'package:elBalad_app/features/home/domin/repo/search_repo.dart';
import 'package:elBalad_app/features/home/presention/cubits/search_cubit.dart/search_state.dart'
    show
        SearchState,
        SearchInitial,
        SearchSucess,
        SearchFailure,
        SearchSortOption;

DateTime _dateOf(ServiceProviderModel model) =>
    model.createdAt ?? DateTime.fromMillisecondsSinceEpoch(0);

class SearchCubit extends Cubit<SearchState> {
  SearchCubit({required this.searchRepo}) : super(SearchInitial());
  final SearchRepo searchRepo;

  SearchSortOption _sortOption = SearchSortOption.newest;
  double? _currentLatitude;
  double? _currentLongitude;
  List<ServiceProviderModel> _searchResults = [];

  void clearSearch() {
    _searchResults = [];
    emit(SearchInitial());
  }

  void searchHerafi({
    required String query,
    required List<ServiceProviderModel> allHerafiList,
    required String selectedCategory,
  }) {
    emit(SearchInitial());
    final result = searchRepo.searchHerafi(
      query: query,
      allHerafiList: allHerafiList,
      selectedCategory: selectedCategory,
    );
    _searchResults = result;
    if (result.isEmpty) {
      emit(SearchFailure());
    } else {
      emit(SearchSucess(searchResults: _sortResults(result)));
    }
  }

  void sortSearchResults({
    required SearchSortOption sortOption,
    double? currentLatitude,
    double? currentLongitude,
  }) {
    _sortOption = sortOption;
    if (currentLatitude != null && currentLongitude != null) {
      _currentLatitude = currentLatitude;
      _currentLongitude = currentLongitude;
    }

    final currentState = state;
    if (currentState is SearchSucess) {
      emit(SearchSucess(searchResults: _sortResults(_searchResults)));
    }
  }

  List<ServiceProviderModel> _sortResults(List<ServiceProviderModel> results) {
    final indexedResults = results.asMap().entries.toList();
    indexedResults.sort((first, second) {
      final comparison = switch (_sortOption) {
        SearchSortOption.newest => _dateOf(
          second.value,
        ).compareTo(_dateOf(first.value)),
        SearchSortOption.rating => second.value.rating.compareTo(
          first.value.rating,
        ),
        SearchSortOption.distance => _compareDistance(
          first.value,
          second.value,
        ),
      };
      return comparison == 0 ? first.key.compareTo(second.key) : comparison;
    });
    return indexedResults.map((entry) => entry.value).toList();
  }

  int _compareDistance(
    ServiceProviderModel first,
    ServiceProviderModel second,
  ) {
    return _distanceFromCurrentPosition(
      first,
    ).compareTo(_distanceFromCurrentPosition(second));
  }

  double _distanceFromCurrentPosition(ServiceProviderModel elBald) {
    final latitude = elBald.latitude;
    final longitude = elBald.longitude;
    final currentLatitude = _currentLatitude;
    final currentLongitude = _currentLongitude;
    if (latitude == null ||
        longitude == null ||
        currentLatitude == null ||
        currentLongitude == null ||
        !latitude.isFinite ||
        !longitude.isFinite ||
        latitude < -90 ||
        latitude > 90 ||
        longitude < -180 ||
        longitude > 180) {
      return double.infinity;
    }

    return Geolocator.distanceBetween(
      currentLatitude,
      currentLongitude,
      latitude,
      longitude,
    );
  }
}

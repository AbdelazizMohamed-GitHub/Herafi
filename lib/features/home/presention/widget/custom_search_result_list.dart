import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/services/service_locator.dart';
import 'package:herafi_app/core/app/failure/location_failure.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/app/utils/localized_labels.dart';
import 'package:herafi_app/core/loading/custom_image_loading.dart';
import 'package:herafi_app/core/services/location_service.dart';
import 'package:herafi_app/features/home/presention/cubits/search_cubit.dart/search_cubit.dart';
import 'package:herafi_app/features/home/presention/cubits/search_cubit.dart/search_state.dart';

class CustomSearchResultList extends StatefulWidget {
  const CustomSearchResultList({
    super.key,
    required this.recentHerafis,
    required this.isHistoryLoading,
    required this.historyLoadFailed,
    required this.onClearHistory,
    required this.onHerafiSelected,
  });

  final List<ServiceProviderModel> recentHerafis;
  final bool isHistoryLoading;
  final bool historyLoadFailed;
  final VoidCallback onClearHistory;
  final ValueChanged<ServiceProviderModel> onHerafiSelected;

  @override
  State<CustomSearchResultList> createState() => _CustomSearchResultListState();
}

class _CustomSearchResultListState extends State<CustomSearchResultList> {
  final LocationService _locationService = getIt<LocationService>();
  SearchSortOption _sortOption = SearchSortOption.newest;
  bool _isLocating = false;

  void _openHerafi(ServiceProviderModel herafi) {
    FocusScope.of(context).unfocus();
    widget.onHerafiSelected(herafi);
    context.push(HerafiRoutes.profile, extra: herafi);
  }

  Future<void> _selectSortOption(SearchSortOption option) async {
    if (option != SearchSortOption.distance) {
      setState(() => _sortOption = option);
      context.read<SearchCubit>().sortSearchResults(sortOption: option);
      return;
    }

    setState(() => _isLocating = true);

    try {
      final position = await _locationService.getCurrentPosition();
      if (!mounted) return;

      setState(() => _sortOption = option);
      context.read<SearchCubit>().sortSearchResults(
        sortOption: option,
        currentLatitude: position.latitude,
        currentLongitude: position.longitude,
      );
    } on CurrentLocationException catch (error) {
      if (!mounted) return;
      LocationFailure.show(
        context: context,
        failure: error.failure,
        locationService: _locationService,
      );
    } finally {
      if (mounted) {
        setState(() => _isLocating = false);
      }
    }
  }

  Widget _buildSortChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Wrap(
          spacing: 8,
          runSpacing: 4,
          children: SearchSortOption.values.map((option) {
            final isDistanceLoading =
                _isLocating && option == SearchSortOption.distance;

            return ChoiceChip(
              label: Text(
                isDistanceLoading
                    ? context.l10n.searchLocationLoading
                    : switch (option) {
                        SearchSortOption.newest =>
                          context.l10n.searchSortNewest,
                        SearchSortOption.rating =>
                          context.l10n.searchSortHighestRated,
                        SearchSortOption.distance =>
                          context.l10n.searchSortNearest,
                      },
              ),
              selected: _sortOption == option,
              onSelected: _isLocating
                  ? null
                  : (selected) {
                      if (selected) _selectSortOption(option);
                    },
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildSearchResults(List<ServiceProviderModel> results) {
    return Column(
      children: [
        _buildSortChips(),
        Expanded(
          child: ListView.builder(
            itemCount: results.length,
            itemBuilder: (context, index) {
              final herafi = results[index];

              return ListTile(
                onTap: () => _openHerafi(herafi),
                leading: ClipOval(
                  child: CustomImageLoading(
                    imageUrl: herafi.imageUrl,
                    width: 50,
                    height: 50,
                  ),
                ),
                title: Text(herafi.name),
                subtitle: Text(
                  herafi.jobTitle!
                      .map((job) => localizedCategoryName(job, context))
                      .join(' ${context.l10n.commonAnd} '),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRecentHistory() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.searchHistoryTitle,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              TextButton(
                onPressed: widget.onClearHistory,
                child: Text(context.l10n.searchHistoryClear),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: widget.recentHerafis.length,
            separatorBuilder: (_, _) => const SizedBox(height: 4),
            itemBuilder: (context, index) {
              final herafi = widget.recentHerafis[index];

              return ListTile(
                onTap: () => _openHerafi(herafi),
                leading: ClipOval(
                  child: CustomImageLoading(
                    imageUrl: herafi.imageUrl,
                    width: 48,
                    height: 48,
                  ),
                ),
                title: Text(herafi.name),
                subtitle: Text(
                  herafi.jobTitle!
                      .map((job) => localizedCategoryName(job, context))
                      .join(' ${context.l10n.commonAnd} '),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryState() {
    if (widget.historyLoadFailed) {
      return Center(child: Text(context.l10n.searchHistoryLoadFailed));
    }

    if (widget.isHistoryLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (widget.recentHerafis.isEmpty) {
      return Center(
        child: Text(
          context.l10n.searchStart,
          style: const TextStyle(fontSize: 16),
        ),
      );
    }

    return _buildRecentHistory();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state is SearchSucess) {
          return Expanded(child: _buildSearchResults(state.searchResults));
        }

        if (state is SearchFailure) {
          return Expanded(
            child: Center(
              child: Text(
                context.l10n.searchNoMatchingResults,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          );
        }

        return Expanded(child: _buildHistoryState());
      },
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/services/service_locator.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/core/services/recent_herafi_service.dart';
import 'package:herafi_app/core/app/utils/localized_labels.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/features/home/presention/cubits/search_cubit.dart/search_cubit.dart';
import 'package:herafi_app/features/home/presention/widget/custom_category_search_item.dart';
import 'package:herafi_app/features/home/presention/widget/custom_search_result_list.dart';
import 'package:herafi_app/features/home/presention/widget/custom_search_field.dart';

class SearchScreenArgs {
  const SearchScreenArgs({
    required this.herafiList,
    required this.sector,
  });

  final List<ServiceProviderModel> herafiList;
  final Sector sector;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.herafiList,
    required this.sector,
  });

  final List<ServiceProviderModel> herafiList;
  final Sector sector;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int? _currentIndex;
  late final List<ServiceCategoryModel> _categories;
  String _selectedCategory = 'الكل';
  String _query = '';
  late final RecentHerafiService _recentHerafiService;
  bool _isHistoryLoading = true;
  bool _historyLoadFailed = false;

  @override
  void initState() {
    super.initState();
    _categories = widget.sector.serviceCategories;
    final allCategoryIndex = _categories.indexWhere(
      (category) => category.name == 'الكل',
    );
    if (allCategoryIndex >= 0) {
      _currentIndex = allCategoryIndex;
    }
    _recentHerafiService = getIt<RecentHerafiService>();
    _loadRecentHistory();
  }

  Future<void> _loadRecentHistory() async {
    try {
      await _recentHerafiService.load();
    } on Exception {
      if (mounted) {
        setState(() => _historyLoadFailed = true);
      }
    } finally {
      if (mounted) {
        setState(() => _isHistoryLoading = false);
      }
    }
  }

  Future<void> _clearRecentHistory() async {
    try {
      await _recentHerafiService.clear();
    } on Exception {
      if (mounted) {
        CustomSnackBarWidget.showToast(
          message: context.l10n.searchClearHistoryFailed,
        );
      }
    }
  }

  void _onHerafiSelected(ServiceProviderModel herafi) {
    unawaited(_recentHerafiService.record(herafi.id));
  }

  void _search(SearchCubit cubit, String query, String selectedCategory) {
    if (query.trim().isEmpty && selectedCategory == 'الكل') {
      cubit.clearSearch();
      return;
    }

    cubit.searchHerafi(
      query: query,
      allHerafiList: widget.herafiList,
      selectedCategory: selectedCategory,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SearchCubit>(),
      child: Builder(
        builder: (context) {
          final searchCubit = context.read<SearchCubit>();

          return SafeArea(
            child: Scaffold(
              body: Column(
                children: [
                  CustomSearchField(
                    searchCategory:
                        widget.sector.localizedName(context),
                    onQueryChanged: (value) {
                      setState(() => _query = value);
                      _search(searchCubit, value, _selectedCategory);
                    },
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 40,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          return CustomCategorySearchItem(
                            category: _categories[index],
                            index: index,
                            currentIndex: _currentIndex,
                            funcation: () {
                              final category = _categories[index];
                              setState(() {
                                _currentIndex = index;
                                _selectedCategory = category.name;
                              });
                              _search(searchCubit, _query, category.name);
                            },
                          );
                        },
                      ),
                    ),
                  ),
                  AnimatedBuilder(
                    animation: _recentHerafiService,
                    builder: (context, _) {
                      final herafisById = {
                        for (final herafi in widget.herafiList)
                          herafi.id: herafi,
                      };

                      final recentHerafis = _recentHerafiService.recentHerafiIds
                          .map((id) => herafisById[id])
                          .whereType<ServiceProviderModel>()
                          .toList();

                      return CustomSearchResultList(
                        recentHerafis: recentHerafis,
                        isHistoryLoading: _isHistoryLoading,
                        historyLoadFailed: _historyLoadFailed,
                        onClearHistory: _clearRecentHistory,
                        onHerafiSelected: _onHerafiSelected,
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

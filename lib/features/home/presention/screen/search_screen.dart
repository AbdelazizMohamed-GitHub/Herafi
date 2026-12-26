import 'dart:async';

import 'package:elbalad_app/core/services/recent_herafi_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:elbalad_app/core/services/service_locator.dart';
import 'package:elbalad_app/core/app/model/service_category_model.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/core/widget/custom_snakbar_widget.dart';
import 'package:elbalad_app/features/home/presention/cubits/search_cubit.dart/search_cubit.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_category_search_item.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_search_result_list.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_search_field.dart';

class SearchScreenArgs {
  const SearchScreenArgs({required this.providerList, required this.sector});

  final List<ServiceProviderModel> providerList;
  final Sector sector;
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.providerList,
    required this.sector,
  });

  final List<ServiceProviderModel> providerList;
  final Sector sector;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int? _currentIndex;
  late final List<ServiceCategoryModel> _categories;
  String _selectedCategory = 'الكل';
  String _query = '';
  late final RecentProviderService _recentProviderService;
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
    _recentProviderService = getIt<RecentProviderService>();
    _loadRecentHistory();
  }

  Future<void> _loadRecentHistory() async {
    try {
      await _recentProviderService.load();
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
      await _recentProviderService.clear();
    } on Exception {
      if (mounted) {
        CustomSnackBarWidget.showToast(message: 'تعذر مسح سجل البحث');
      }
    }
  }

  void _onHerafiSelected(ServiceProviderModel elBald) {
    unawaited(_recentProviderService.record(elBald.id));
  }

  void _search(SearchCubit cubit, String query, String selectedCategory) {
    if (query.trim().isEmpty && selectedCategory == 'الكل') {
      cubit.clearSearch();
      return;
    }

    cubit.searchHerafi(
      query: query,
      allHerafiList: widget.providerList,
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
                        AppList.serviceList[widget.sector.index].name,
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
                    animation: _recentProviderService,
                    builder: (context, _) {
                      final elBaldsById = {
                        for (final elBald in widget.providerList)
                          elBald.id: elBald,
                      };

                      final recentHerafis = _recentProviderService
                          .recentHerafiIds
                          .map((id) => elBaldsById[id])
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

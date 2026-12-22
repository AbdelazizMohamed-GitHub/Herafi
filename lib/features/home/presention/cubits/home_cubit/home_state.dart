import 'package:elBalad_app/core/app/failure/app_failure.dart';
import 'package:elBalad_app/core/app/model/service_provider_model.dart';

class HomeState {}

class HomeInitial extends HomeState {}

class ChangeCategoryState extends HomeState {
  final String selectedCategory;
  ChangeCategoryState({required this.selectedCategory});
}

class GetHomeDataLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<ServiceProviderModel> fanyList;
  HomeLoaded({required this.fanyList});
}

class HomeError extends HomeState {
  final AppFailure failure;
  HomeError({required this.failure});
}

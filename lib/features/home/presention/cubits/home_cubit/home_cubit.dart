import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/constant/data/app_list.dart';
import 'package:herafi_app/features/home/domin/repo/home_repo.dart';
import 'package:herafi_app/features/home/presention/cubits/home_cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.homeRepo}) : super(HomeInitial());
  final HomeRepo homeRepo;

  Sector selectedSector = Sector.herafi;
  String selectedCategory = 'الكل';
  List<ServiceProviderModel> allHerafiList = [];

  int _requestId = 0; // لمنع الـ race condition

  Future<void> selectSector(Sector sector) async {
    if (sector == selectedSector) return;
    selectedSector = sector;
    selectedCategory = 'الكل';
    allHerafiList = []; // القائمة القديمة مبقتش تخص القطاع الجديد
    await getHomeData();
  }

  Future<void> selectCategory(String category) async {
    if (category == selectedCategory) return;
    selectedCategory = category;
    await getHomeData();
  }

  Future<void> getHomeData() async {
    final id = ++_requestId;
    emit(GetHomeDataLoading());

    final result = await homeRepo.getHomeData(
      sector: selectedSector,
      category: selectedCategory,
    );

    if (id != _requestId) return; // جه طلب أحدث، تجاهل الرد ده

    result.fold(
      (failure) => emit(HomeError(failure: failure)),
      (list) {
        if (selectedCategory == 'الكل') allHerafiList = list;
        emit(HomeLoaded(herafiList: list));
      },
    );
  }
}
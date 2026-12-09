import 'package:flutter/widgets.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';

extension SectorLocalizationX on Sector {
  String localizedName(BuildContext context) => switch (this) {
    Sector.herafi => context.l10n.sectorCraftsmen,
    Sector.doctor => context.l10n.sectorDoctors,
    Sector.trasport => context.l10n.sectorTransport,
  };
}

extension ServiceCategoryLocalizationX on ServiceCategoryModel {
  String localizedName(BuildContext context) =>
      localizedCategoryName(name, context);
}

extension ServiceProviderRoleLocalizationX on ServiceProviderRole {
  String localizedName(BuildContext context) => switch (this) {
    ServiceProviderRole.herafi => context.l10n.signUpProvider,
    ServiceProviderRole.doctor => context.l10n.sectorDoctors,
    ServiceProviderRole.trasport => context.l10n.sectorTransport,
    ServiceProviderRole.user => context.l10n.signUpCustomer,
  };
}

String localizedCategoryName(String name, BuildContext context) =>
    switch (name) {
      'الكل' => context.l10n.commonAll,
      'حرفيون' => context.l10n.sectorCraftsmen,
      'أطباء' => context.l10n.sectorDoctors,
      'توصيل ونقل' => context.l10n.sectorTransport,
      'السباكة' => context.l10n.categoryPlumbing,
      'الكهرباء' => context.l10n.categoryElectrical,
      'النجارة' => context.l10n.categoryCarpentry,
      'الدهانات' => context.l10n.categoryPainting,
      'التكييف' => context.l10n.categoryAirConditioning,
      'الزجاج' => context.l10n.categoryGlass,
      'المحارة' => context.l10n.categoryPlastering,
      'الألوميتال' => context.l10n.categoryAluminum,
      'السيراميك' => context.l10n.categoryCeramics,
      'جبس بورد' => context.l10n.categoryGypsumBoard,
      'البورسلين' => context.l10n.categoryPorcelain,
      'صيانة الأجهزة' => context.l10n.categoryApplianceMaintenance,
      'صيدلية' => context.l10n.categoryPharmacy,
      'طب عام' => context.l10n.categoryGeneralMedicine,
      'أسنان' => context.l10n.categoryDentistry,
      'أطفال' => context.l10n.categoryPediatrics,
      'عظام' => context.l10n.categoryOrthopedics,
      'باطنة' => context.l10n.categoryInternalMedicine,
      'عيون' => context.l10n.categoryOphthalmology,
      'قلب وأوعية' => context.l10n.categoryCardiology,
      'أنف وأذن' => context.l10n.categoryEnt,
      'جلدية' => context.l10n.categoryDermatology,
      'نساء وتوليد' => context.l10n.categoryGynecology,
      'مخ وأعصاب' => context.l10n.categoryNeurology,
      'تحاليل' => context.l10n.categoryLabTests,
      'علاج طبيعي' => context.l10n.categoryPhysicalTherapy,
      'تغذية' => context.l10n.categoryNutrition,
      'أشعة' => context.l10n.categoryRadiology,
      'تطعيمات' => context.l10n.categoryVaccinations,
      'دليفري' => context.l10n.categoryDelivery,
      'مشاوير' => context.l10n.categoryErrands,
      _ => name,
    };

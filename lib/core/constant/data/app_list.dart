import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';
import 'package:herafi_app/core/constant/assets/app_image.dart';

class AppList {
  static List<ServiceCategoryModel> herfaList = [
    ServiceCategoryModel(
      name: 'الكل',
      imagePath: AppImage.allHerafi,
      color: Color.fromARGB(255, 213, 216, 221),
    ),
    ServiceCategoryModel(
      name: 'السباكة',
      imagePath: AppImage.sabak,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'الكهرباء',
      imagePath: AppImage.kahraba,
      color: Color(0xffFEFCE8),
    ),
    ServiceCategoryModel(
      name: 'النجارة',
      imagePath: AppImage.nagar,
      color: Color(0xffFFF7ED),
    ),
    ServiceCategoryModel(
      name: 'الدهانات',
      imagePath: AppImage.dehan,
      color: Color(0xffF0FDF4),
    ),
    ServiceCategoryModel(
      name: 'التكييف',
      imagePath: AppImage.takyef,
      color: Color(0xffE8E9E9),
    ),
    ServiceCategoryModel(
      name: 'الزجاج',
      imagePath: AppImage.zgag,
      color: Color(0xffE1E7F2),
    ),
    ServiceCategoryModel(
      name: 'المحارة',
      imagePath: AppImage.mehara,
      color: Color(0xffE7E8E8),
    ),
    ServiceCategoryModel(
      name: 'الألوميتال',
      imagePath: AppImage.almontal,
      color: Color(0xffE2E8F3),
    ),
    ServiceCategoryModel(
      name: 'السيراميك',
      imagePath: AppImage.saramek,
      color: Color(0xffF9EBE4),
    ),
    ServiceCategoryModel(
      name: 'جبس بورد',
      imagePath: AppImage.gebsboard,
      color: Color(0xffF0E8E3),
    ),
    ServiceCategoryModel(
      name: 'البورسلين',
      imagePath: AppImage.borcolen,
      color: Color(0xffE4F2E9),
    ),
    ServiceCategoryModel(
      name: 'صيانة الأجهزة',
      imagePath: AppImage.seyantelaghaza,
      color: Color(0xffE9E9EB),
    ),
  ];
  static List<ServiceCategoryModel> doctorList = [
    ServiceCategoryModel(
      name: 'الكل',
      imagePath: AppImage.allDoctor,
      color: Color(0xffD5D8DD),
    ),
    ServiceCategoryModel(
      name: 'طب عام',
      imagePath: AppImage.general,
      color: Color(0xff181A2F),
    ),
    ServiceCategoryModel(
      name: 'باطنة',
      imagePath: AppImage.internal,
      color: Color(0xffF0FDFA),
    ),
    ServiceCategoryModel(
      name: 'أسنان',
      imagePath: AppImage.dentistry,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'أطفال',
      imagePath: AppImage.pediatrics,
      color: Color(0xffFEF9C3),
    ),
    ServiceCategoryModel(
      name: 'عظام',
      imagePath: AppImage.orthopedics,
      color: Color(0xffFFEDE3),
    ),
    ServiceCategoryModel(
      name: 'عيون',
      imagePath: AppImage.ophthalmology,
      color: Color(0xffECFDF5),
    ),
    ServiceCategoryModel(
      name: 'قلب وأوعية',
      imagePath: AppImage.cardiology,
      color: Color(0xffFFF1F2),
    ),
    ServiceCategoryModel(
      name: 'أنف وأذن',
      imagePath: AppImage.ent,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'جلدية',
      imagePath: AppImage.dermatology,
      color: Color(0xffFFEDE3),
    ),
    ServiceCategoryModel(
      name: 'نساء وتوليد',
      imagePath: AppImage.gynecology,
      color: Color(0xffFFF1F2),
    ),
    ServiceCategoryModel(
      name: 'مخ وأعصاب',
      imagePath: AppImage.neurology,
      color: Color(0xffF0FDFA),
    ),
    ServiceCategoryModel(
      name: 'تحاليل',
      imagePath: AppImage.laboratory,
      color: Color(0xffECFDF5),
    ),
    ServiceCategoryModel(
      name: 'علاج طبيعي',
      imagePath: AppImage.physicalTherapy,
      color: Color(0xffFEF9C3),
    ),
    ServiceCategoryModel(
      name: 'تغذية',
      imagePath: AppImage.nutrition,
      color: Color(0xffECFDF5),
    ),
    ServiceCategoryModel(
      name: 'أشعة',
      imagePath: AppImage.radiology,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'تطعيمات',
      imagePath: AppImage.vaccines,
      color: Color(0xffF0FDFA),
    ),
  ];


  // توصيل ونقل
static List<ServiceCategoryModel> transportList = [
  ServiceCategoryModel(
    name: 'ربع نقل',
    imagePath: AppImage.rob3Naql,
    color: Color(0xffEFF6FF),
  ),
  ServiceCategoryModel(
    name: 'دليفري',
    imagePath: AppImage.delivery,
    color: Color(0xffFFF1EC),
  ),
  ServiceCategoryModel(
    name: 'نقل عفش',
    imagePath: AppImage.naqlAfsh,
    color: Color(0xffFEF9C3),
  ),
  ServiceCategoryModel(
    name: 'مشاوير',
    imagePath: AppImage.mashaweer,
    color: Color(0xffECFDF5),
  ),
];

// صيدليات وطوارئ
final List<ServiceCategoryModel> emergencyServices = [
  ServiceCategoryModel(
    name: 'صيدلية',
    imagePath: AppImage.pharmacy,
    color: Color(0xffF0FDF4),
  ),
  ServiceCategoryModel(
    name: 'ونش إنقاذ',
    imagePath: AppImage.winch,
    color: Color(0xffFFF1F2),
  ),
  ServiceCategoryModel(
    name: 'فتح أقفال',
    imagePath: AppImage.lockOpening,
    color: Color(0xffFFFBEB),
  ),
  ServiceCategoryModel(
    name: 'نظافة',
    imagePath: AppImage.cleaning,
    color: Color(0xffEFF6FF),
  ),
];
}

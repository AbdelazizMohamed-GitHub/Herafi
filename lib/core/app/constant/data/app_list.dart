import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/model/service_category_model.dart';
import 'package:herafi_app/core/app/constant/assets/app_image.dart';


enum AccountType { client, provider }

enum Sector { herafi, doctor, trasport, engineer, teacher }

extension SectorX on Sector {
  List<ServiceCategoryModel> get serviceCategories => switch (this) {
    Sector.herafi => AppList.herafiList,
    Sector.doctor => AppList.doctorList,
    Sector.trasport => AppList.trasportList,
    Sector.engineer => AppList.engineerList,
    Sector.teacher => AppList.teacherList,
  };
}

class AppList {
  static List<ServiceCategoryModel> serviceList = [
    ServiceCategoryModel(
      name: 'حرفيون',
      color: Color(0xFFFBE7E7),
      imagePath: AppImage.allHerafi,
    ),
    ServiceCategoryModel(
      name: 'أطباء',
      color: Color(0xFFE8F3F5),
      imagePath: AppImage.allDoctor,
    ),

    ServiceCategoryModel(
      name: 'توصيل ونقل',
      color: Color(0xFFE5EEF9),
      imagePath: AppImage.delivery,
    ),
    ServiceCategoryModel(
      name: 'مهندسين',
      color: Color(0xffEFF6FF),
      imagePath: AppImage.allEngineer,
    ),
    ServiceCategoryModel(
      name: 'معلمين',
      color: Color(0xffEFF6FF),
      imagePath: AppImage.allTeacher,
    ),
  ];

  static List<ServiceCategoryModel> herafiList = [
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
      imagePath: AppImage.internal,
      color: Color(0xffD5D8DD),
    ),
    ServiceCategoryModel(
      name: 'صيدلية',
      imagePath: AppImage.pharmacy,
      color: Color(0xffF0FDF4),
    ),
    ServiceCategoryModel(
      name: 'طب عام',
      imagePath: AppImage.general,
      color: Color.fromARGB(255, 166, 168, 196),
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
      name: 'باطنة',
      imagePath: AppImage.internal,
      color: Color(0xffF0FDFA),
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

  // صيدليات وطوارئ
  static final List<ServiceCategoryModel> trasportList = [
    ServiceCategoryModel(
      name: 'الكل',
      imagePath: AppImage.allHerafi,
      color: Color(0xffFFF1EC),
    ),
    ServiceCategoryModel(
      name: 'دليفري',
      imagePath: AppImage.delivery,
      color: Color(0xffFFF1EC),
    ),
    ServiceCategoryModel(
      name: 'مشاوير',
      imagePath: AppImage.mashaweer,
      color: Color(0xffECFDF5),
    ),
  ];

  static List<ServiceCategoryModel> engineerList = [
    ServiceCategoryModel(
      name: 'الكل',
      imagePath: AppImage.allEngineer,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'مدني',
      imagePath: AppImage.civil,
      color: Color(0xff14162B),
    ),
    ServiceCategoryModel(
      name: 'معماري',
      imagePath: AppImage.architecture,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'كهرباء',
      imagePath: AppImage.electrical,
      color: Color(0xffFEF9C3),
    ),
    ServiceCategoryModel(
      name: 'ميكانيكا',
      imagePath: AppImage.mechanical,
      color: Color(0xffFFEDE3),
    ),
    ServiceCategoryModel(
      name: 'ديكور',
      imagePath: AppImage.decoration,
      color: Color(0xffFFF1F2),
    ),
    ServiceCategoryModel(
      name: 'برمجيات',
      imagePath: AppImage.software,
      color: Color(0xffF0FDFA),
    ),
    ServiceCategoryModel(
      name: 'شبكات',
      imagePath: AppImage.networks,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'مساحة',
      imagePath: AppImage.surveying,
      color: Color(0xffECFDF5),
    ),
  ];

  static List<ServiceCategoryModel> teacherList = [
    ServiceCategoryModel(
      name: 'الكل',
      imagePath: AppImage.allTeacher,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'لغة عربية',
      imagePath: AppImage.arabic,
      color: Color(0xffECFDF5),
    ),
    ServiceCategoryModel(
      name: 'لغات',
      imagePath: AppImage.languages,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'رياضيات',
      imagePath: AppImage.math,
      color: Color(0xffFEF9C3),
    ),
    ServiceCategoryModel(
      name: 'فيزياء وكيمياء',
      imagePath: AppImage.physicsChemistry,
      color: Color(0xffF0FDFA),
    ),
    ServiceCategoryModel(
      name: 'أحياء',
      imagePath: AppImage.biology,
      color: Color(0xffECFDF5),
    ),
    ServiceCategoryModel(
      name: 'حاسب آلي',
      imagePath: AppImage.computer,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'تأسيس',
      imagePath: AppImage.foundation,
      color: Color(0xffFFEDE3),
    ),
    ServiceCategoryModel(
      name: 'تحفيظ قرآن',
      imagePath: AppImage.quran,
      color: Color(0xffFEF9C3),
    ),
    ServiceCategoryModel(
      name: 'تاريخ',
      imagePath: AppImage.history,
      color: Color(0xffFFEDE3),
    ),
    ServiceCategoryModel(
      name: 'جغرافيا',
      imagePath: AppImage.geography,
      color: Color(0xffF0FDFA),
    ),
    ServiceCategoryModel(
      name: 'علم نفس',
      imagePath: AppImage.psychology,
      color: Color(0xffFFF1F2),
    ),
    ServiceCategoryModel(
      name: 'إحصاء',
      imagePath: AppImage.statistics,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'فرنساوي',
      imagePath: AppImage.french,
      color: Color(0xffEFF6FF),
    ),
    ServiceCategoryModel(
      name: 'رسم وفنون',
      imagePath: AppImage.art,
      color: Color(0xffECFDF5),
    ),
    ServiceCategoryModel(
      name: 'موسيقى',
      imagePath: AppImage.music,
      color: Color(0xffFEF9C3),
    ),
    ServiceCategoryModel(
      name: 'تخاطب',
      imagePath: AppImage.speech,
      color: Color(0xffF0FDFA),
    ),
  ];
}
import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/model/herfa_model.dart';
import 'package:herafi_app/core/constant/assets/herfa_image.dart';

List<HerfaModel> herfaList = [
  HerfaModel(
    herfaName: 'الكل',
    herfaImagePath: HerfaImage.all,
    herfaColor: Color.fromARGB(255, 213, 216, 221),
  ),
  HerfaModel(
    herfaName: 'السباكة',
    herfaImagePath: HerfaImage.sabak,
    herfaColor: Color(0xffEFF6FF),
  ),
  HerfaModel(
    herfaName: 'الكهرباء',
    herfaImagePath: HerfaImage.kahraba,
    herfaColor: Color(0xffFEFCE8),
  ),
  HerfaModel(
    herfaName: 'النجارة',
    herfaImagePath: HerfaImage.nagar,
    herfaColor: Color(0xffFFF7ED),
  ),
  HerfaModel(
    herfaName: 'الدهانات',
    herfaImagePath: HerfaImage.dehan,
    herfaColor: Color(0xffF0FDF4),
  ),
  HerfaModel(
    herfaName: 'التكييف',
    herfaImagePath: HerfaImage.takyef,
    herfaColor: Color(0xffE8E9E9),
  ),
  HerfaModel(
    herfaName: 'الزجاج',
    herfaImagePath: HerfaImage.zgag,
    herfaColor: Color(0xffE1E7F2),
  ),
  HerfaModel(
    herfaName: 'المحارة',
    herfaImagePath: HerfaImage.mehara,
    herfaColor: Color(0xffE7E8E8),
  ),
  HerfaModel(
    herfaName: 'الألوميتال',
    herfaImagePath: HerfaImage.almontal,
    herfaColor: Color(0xffE2E8F3),
  ),
  HerfaModel(
    herfaName: 'السيراميك',
    herfaImagePath: HerfaImage.saramek,
    herfaColor: Color(0xffF9EBE4),
  ),
  HerfaModel(
    herfaName: 'جبس بورد',
    herfaImagePath: HerfaImage.gebsboard,
    herfaColor: Color(0xffF0E8E3),
  ),
  HerfaModel(
    herfaName: 'البورسلين',
    herfaImagePath: HerfaImage.borcolen,
    herfaColor: Color(0xffE4F2E9),
  ),
  HerfaModel(
    herfaName: 'صيانة الأجهزة',
    herfaImagePath: HerfaImage.seyantelaghaza,
    herfaColor: Color(0xffE9E9EB),
  ),
];

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/features/home/presention/widget/custom_back_button.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_edit_profile_body_widget.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_edit_profile_header_widget.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key, required this.elBald});
  final ServiceProviderModel elBald;

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  Uint8List? selectedImage;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: CustomBackButton(),
        title: Text('تعديل الملف الشخصي'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomEditProfileHeaderWidget(
              imageUrl: widget.elBald.imageUrl,
              selectedImageCallback: (selectedImage) {
                setState(() {
                  this.selectedImage = selectedImage;
                });
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: CustomEditProfileBodyWidget(
                elBald: widget.elBald,
                selectedImage: selectedImage,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

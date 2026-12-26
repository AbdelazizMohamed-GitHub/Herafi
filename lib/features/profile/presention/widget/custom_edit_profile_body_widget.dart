import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:elbalad_app/core/app/model/service_category_model.dart';
import 'package:elbalad_app/core/app/model/service_provider_model.dart';
import 'package:elbalad_app/core/app/model/user_model.dart';
import 'package:elbalad_app/core/app/theme/app_colors.dart';
import 'package:elbalad_app/core/app/theme/app_style.dart';

import 'package:elbalad_app/core/app/utils/app_validate.dart';
import 'package:elbalad_app/core/app/constant/data/app_list.dart';
import 'package:elbalad_app/core/app/utils/app_functions.dart';
import 'package:elbalad_app/core/widget/custom_snakbar_widget.dart';
import 'package:elbalad_app/core/widget/custom_text_form.dart';
import 'package:elbalad_app/core/widget/cutom_button.dart';
import 'package:elbalad_app/features/profile/presention/cubit/profile_cubit.dart';
import 'package:elbalad_app/features/profile/presention/cubit/profile_state.dart';
import 'package:elbalad_app/features/profile/presention/screen/location_picker_screen.dart';
import 'package:elbalad_app/features/profile/presention/widget/custom_job_widget.dart';
import 'package:latlong2/latlong.dart';

class CustomEditProfileBodyWidget extends StatefulWidget {
  const CustomEditProfileBodyWidget({
    super.key,
    required this.elBald,
    required this.selectedImage,
  });

  final ServiceProviderModel elBald;
  final Uint8List? selectedImage;

  @override
  State<CustomEditProfileBodyWidget> createState() =>
      _CustomEditProfileBodyWidgetState();
}

class _CustomEditProfileBodyWidgetState
    extends State<CustomEditProfileBodyWidget> {
  /// أقصى عدد حروف للنبذة
  static const _bioMaxLength = 300;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _whatsappController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();

  /// هل الواتساب نفس رقم الهاتف؟
  bool _sameWhatsAppAsPhone = true;

  AutovalidateMode _autovalidate = AutovalidateMode.disabled;

  late final List<ServiceCategoryModel> _jobCategories;
  String? _job1;
  String? _job2;
  double? _latitude;
  double? _longitude;

  bool get _isProvider => widget.elBald.role != AccountType.client;

  bool get _hasValidLocation =>
      AppFunctions.isValidLocation(_latitude, _longitude);

  // ───────────────────────────── Lifecycle ─────────────────────────────

  @override
  void initState() {
    super.initState();
    final elBald = widget.elBald;

    _nameController.text = elBald.name;
    _phoneController.text = elBald.phoneNumber;

    // تهيئة الواتساب
    final wa = elBald.whatsappNumber?.trim() ?? '';
    _whatsappController.text = wa;
    _sameWhatsAppAsPhone = wa.isEmpty || wa == elBald.phoneNumber.trim();

    if (_isProvider) {
      _jobCategories = elBald.sector.serviceCategories;
      _locationController.text = elBald.location ?? '';
      _latitude = elBald.latitude;
      _longitude = elBald.longitude;

      // لو description في الموديل مش nullable شيل `?? ''`
      _descriptionController.text = elBald.description ?? '';

      final jobs = elBald.jobTitle ?? const <String>[];
      _job1 = AppFunctions.validJobOrNull(
        jobs.isNotEmpty ? jobs[0] : null,
        _jobCategories,
      );
      _job2 = AppFunctions.validJobOrNull(
        jobs.length > 1 ? jobs[1] : null,
        _jobCategories,
      );
    } else {
      _jobCategories = const [];
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _whatsappController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();

    super.dispose();
  }

  // ───────────────────────────── Actions ─────────────────────────────

  Future<void> _selectLocation() async {
    final location = await Navigator.of(context).push<LatLng>(
      MaterialPageRoute(
        builder: (_) => LocationPickerScreen(
          initialLatitude: _latitude,
          initialLongitude: _longitude,
        ),
      ),
    );
    if (!mounted || location == null) return;

    setState(() {
      _latitude = location.latitude;
      _longitude = location.longitude;
    });
  }

  void _showError(String message) {
    CustomSnackBarWidget.show(
      context,
      message: message,
      type: SnackBarType.error,
    );
  }

  bool _validateJobs() {
    final error = AppFunctions.validateJobs(job1: _job1, job2: _job2);
    if (error != null) {
      _showError(error);
      return false;
    }
    return true;
  }

  ServiceProviderModel _buildUpdatedModel() {
    final phone = _phoneController.text.trim();

    // لو «نفس الرقم» أو الحقل فاضي → نستخدم رقم الهاتف
    final rawWa = _sameWhatsAppAsPhone ? '' : _whatsappController.text.trim();
    final whatsapp = rawWa.isEmpty ? phone : rawWa;

    final base = widget.elBald.copyWith(
      name: _nameController.text.trim(),
      phoneNumber: phone,
      whatsappNumber: whatsapp,
    );
    if (!_isProvider) return base;

    return base.copyWith(
      location: _locationController.text.trim(),
      latitude: _latitude,
      longitude: _longitude,
      description: _descriptionController.text.trim(),
      jobTitle: [_job1!, if (_job2 != null && _job2!.trim().isNotEmpty) _job2!],
    );
  }

  UserModel _buildUpdatedUser(ServiceProviderModel updated) {
    return UserModel(
      id: updated.id,
      name: updated.name,
      phone: updated.phoneNumber,
      imageUrl: updated.imageUrl,
      role: updated.role,
      createdAt: updated.createdAt,
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      setState(() => _autovalidate = AutovalidateMode.always);
      return;
    }
    if (_isProvider && !_validateJobs()) return;

    final cubit = context.read<ProfileCubit>();
    final updated = _buildUpdatedModel();

    if (_isProvider) {
      await cubit.updateProviderProfile(
        provider: updated,
        selectedImage: widget.selectedImage,
      );
    } else {
      await cubit.updateClientProfile(
        user: _buildUpdatedUser(updated),
        selectedImage: widget.selectedImage,
      );
    }
  }

  // ───────────────────────────── UI ─────────────────────────────

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listenWhen: (prev, curr) =>
          curr is ProfileError ||
          (curr is ProfileLoaded && prev is GetProfileDataLoading) ||
          (curr is ClientProfileLoaded && prev is GetProfileDataLoading),
      listener: (context, state) {
        if (state is ProfileError) {
          _showError(state.failure.message.toString());
        } else if (state is ProfileLoaded || state is ClientProfileLoaded) {
          context.pop(true);
        }
      },
      builder: (context, state) {
        final isLoading =
            state is UpdateProfileDataLoading || state is GetProfileDataLoading;

        return Form(
          key: _formKey,
          autovalidateMode: _autovalidate,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              _buildBasicFields(enabled: !isLoading),
              if (_isProvider) _buildProviderFields(enabled: !isLoading),
              const SizedBox(height: 16),
              CustomButton(
                icon: Icons.done,
                isLoading: isLoading,
                onPressed: _submit,
                text: isLoading ? 'جارٍ الحفظ...' : 'حفظ التعديلات',
                color: AppColors.secondaryColor,
                textStyle: AppStyles.text20RegularWhite,
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBasicFields({required bool enabled}) {
    return Column(
      children: [
        CustomTextForm(
          enabled: enabled,
          text: 'تعديل الاسم',
          kType: TextInputType.name,
          pIcon: Icons.person,
          textController: _nameController,
          validator: AppValidate.name,
        ),
        const SizedBox(height: 16),
        CustomTextForm(
          enabled: enabled,
          text: 'رقم الهاتف',
          kType: TextInputType.phone,
          pIcon: Icons.phone,
          textController: _phoneController,
          validator: (value) {
            final hasValue = value?.trim().isNotEmpty ?? false;
            return (_isProvider || hasValue) ? AppValidate.phone(value) : null;
          },
        ),
        const SizedBox(height: 8),

        // اختيار: الواتساب بنفس رقم الهاتف
        CheckboxListTile(
          value: _sameWhatsAppAsPhone,
          onChanged: enabled
              ? (v) {
                  setState(() {
                    _sameWhatsAppAsPhone = v ?? true;
                    if (_sameWhatsAppAsPhone) {
                      _whatsappController.clear();
                    }
                  });
                }
              : null,
          title: const Text(
            'الواتساب بنفس رقم الهاتف',
            style: TextStyle(fontSize: 14),
          ),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
          dense: true,
        ),

        // حقل الواتساب — يظهر بس لو مختلف
        if (!_sameWhatsAppAsPhone) ...[
          const SizedBox(height: 8),
          CustomTextForm(
            enabled: enabled,
            text: 'رقم الواتساب',
            kType: TextInputType.phone,
            pIcon: Icons.chat,
            textController: _whatsappController,
            validator: (value) {
              final hasValue = value?.trim().isNotEmpty ?? false;
              // لو فاضي نستخدم رقم الهاتف، لو مكتوب لازم يكون رقم صحيح
              return hasValue ? AppValidate.phone(value) : null;
            },
          ),
          const Padding(
            padding: EdgeInsetsDirectional.only(top: 6, start: 12),
            child: Text(
              'اتركه فارغًا لاستخدام رقم الهاتف',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildProviderFields({required bool enabled}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomJobWidget(
          categories: _jobCategories,
          enabled: enabled,
          selectedJob1: _job1,
          selectedJob2: _job2,
          onJob1Changed: (value) => setState(() => _job1 = value),
          onJob2Changed: (value) => setState(() => _job2 = value),
        ),
        CustomTextForm(
          enabled: enabled,
          text: 'تعديل الموقع',
          kType: TextInputType.streetAddress,
          pIcon: Icons.location_on,
          textController: _locationController,
          validator: (value) =>
              _hasValidLocation ? null : AppValidate.location(value),
          sIcon: IconButton(
            onPressed: enabled ? _selectLocation : null,
            icon: const Icon(Icons.map_outlined),
            tooltip: 'اختيار الموقع من الخريطة',
          ),
        ),
        if (_hasValidLocation)
          const Padding(
            padding: EdgeInsetsDirectional.only(top: 6, start: 12),
            child: Text('تم تحديد الموقع على الخريطة'),
          ),

        const SizedBox(height: 12),

        // نبذة عن الصنايعي (اختيارية)
        CustomTextForm(
          enabled: enabled,
          text: 'اكتب نبذة عنك',
          kType: TextInputType.multiline,
          lines: 3,
          pIcon: Icons.info_outline,
          textController: _descriptionController,
          validator: (value) {
            if ((value?.trim().length ?? 0) > _bioMaxLength) {
              return 'النبذة لازم تكون أقل من $_bioMaxLength حرف';
            }
            return null;
          },
        ),

        // عداد الحروف
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _descriptionController,
          builder: (context, value, _) {
            final length = value.text.trim().length;
            final over = length > _bioMaxLength;
            return Padding(
              padding: const EdgeInsetsDirectional.only(top: 6, end: 12),
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  '$length/$_bioMaxLength',
                  style: TextStyle(
                    fontSize: 12,
                    color: over ? Theme.of(context).colorScheme.error : null,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

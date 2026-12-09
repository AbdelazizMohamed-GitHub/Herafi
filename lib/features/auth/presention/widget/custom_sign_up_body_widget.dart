import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/app_validate.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/core/widget/custom_drop_down_form_field_widget.dart';
import 'package:herafi_app/core/widget/custom_snakbar_widget.dart';
import 'package:herafi_app/core/widget/custom_text_form.dart';
import 'package:herafi_app/core/widget/cutom_button.dart';
import 'package:herafi_app/features/auth/domin/entity/user_entity.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_cubit.dart';
import 'package:herafi_app/features/auth/presention/cubits/auth_state.dart';

class CustomSignUpBodyWidget extends StatefulWidget {
  const CustomSignUpBodyWidget({super.key, this.user});

  final UserEntity? user;

  @override
  State<CustomSignUpBodyWidget> createState() => _CustomSignUpBodyWidgetState();
}

class _CustomSignUpBodyWidgetState extends State<CustomSignUpBodyWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  final _phoneController = TextEditingController();
  bool _isServiceProvider = true;
  Sector _selectedSector = Sector.herafi;
  String? _selectedJob;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user?.name ?? '');
    final user = widget.user;
    if (user != null) context.read<AuthCubit>().setAuthenticatedUser(user);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  String? _validatePhone(String? value) {
    final phone = value?.trim() ?? '';
    if (_isServiceProvider || phone.isNotEmpty) {
      return AppValidate.phone(phone);
    }
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    if (_isServiceProvider && _selectedJob == null) {
      CustomSnackBarWidget.showToast(
        message: 'اختار التخصص أولاً',
        type: SnackBarType.error,
      );
      return;
    }

    context.read<AuthCubit>().createAccount(
          name: _nameController.text,
          role: _isServiceProvider
              ? _selectedSector.role
              : ServiceProviderRole.user,
          job: _selectedJob ?? '',
          phoneNumber: _phoneController.text,
        );
  }

  Future<void> _goToSignIn() async {
    await context.read<AuthCubit>().signOut();
    if (mounted) context.go(HerafiRoutes.signIn);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('الاسم', style: HerafiStyles.text16BlackBold),
          const SizedBox(height: 4),
          CustomTextForm(
            textController: _nameController,
            pIcon: Icons.person,
            text: 'ادخل اسمك',
            kType: TextInputType.name,
            validator: AppValidate.name,
          ),
          const SizedBox(height: 12),
          const Text('الفئة', style: HerafiStyles.text16BlackBold),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: const Text('مستخدم'),
                selected: !_isServiceProvider,
                onSelected: (selected) {
                  if (!selected) return;
                  setState(() {
                    _isServiceProvider = false;
                    _selectedJob = null;
                  });
                },
              ),
              ChoiceChip(
                label: const Text('مقدم خدمة'),
                selected: _isServiceProvider,
                onSelected: (selected) {
                  if (selected) setState(() => _isServiceProvider = true);
                },
              ),
            ],
          ),
          if (_isServiceProvider) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: Sector.values.map((sector) {
                final isSelected = sector == _selectedSector;
                return ChoiceChip(
                  label: Text(AppList.serviceList[sector.index].name),
                  selected: isSelected,
                  showCheckmark: true,
                  checkmarkColor: Colors.white,
                  selectedColor: HerafiColors.darkBlueColor,
                  labelStyle: isSelected
                      ? HerafiStyles.text16BoldWhite
                      : HerafiStyles.text16BlackBold,
                  onSelected: (selected) {
                    if (!selected) return;
                    setState(() {
                      _selectedSector = sector;
                      _selectedJob = null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            const Text('التخصص', style: HerafiStyles.text16BlackBold),
            const SizedBox(height: 8),
            CustomDropdownFormField(
              key: ValueKey(_selectedSector),
              categories: _selectedSector.serviceCategories
                  .where((category) => category.name != 'الكل')
                  .toList(),
              onChanged: (value) => _selectedJob = value,
            ),
          ],
          const SizedBox(height: 12),
          Text(
            _isServiceProvider
                ? 'رقم الهاتف (مطلوب لمقدم الخدمة)'
                : 'رقم الهاتف (اختياري)',
            style: HerafiStyles.text16BlackBold,
          ),
          const SizedBox(height: 4),
          CustomTextForm(
            textController: _phoneController,
            pIcon: Icons.phone,
            text: 'رقم الهاتف',
            kType: TextInputType.phone,
            validator: _validatePhone,
          ),
          const SizedBox(height: 16),
          BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthError) {
                CustomSnackBarWidget.showToast(
                  message: state.failure.message,
                  type: SnackBarType.error,
                );
              }
              if (state is AuthSuccess && state.profileCompleted) {
                context.go(HerafiRoutes.home);
              }
            },
            builder: (context, state) {
              final isLoading = state is AuthLoading;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomButton(
                    onPressed: isLoading ? null : _submit,
                    text: isLoading ? 'جارٍ إنشاء الحساب...' : 'إنشاء الحساب',
                    color: HerafiColors.goldColor,
                    textStyle: HerafiStyles.text20White,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('لديك حساب بالفعل؟'),
                      TextButton(
                        onPressed: isLoading ? null : _goToSignIn,
                        child: const Text(
                          'سجّل الدخول',
                          style: TextStyle(
                            color: HerafiColors.darkBlueColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:herafi_app/core/app/theme/app_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/utils/app_validate.dart';
import 'package:herafi_app/core/constant/assets/app_image.dart';
import 'package:herafi_app/core/constant/data/app_list.dart';
import 'package:herafi_app/core/widget/custom_text_form.dart';
import 'package:herafi_app/features/auth/presention/screens/widget/custom_service_provider_body.dart';
import 'package:herafi_app/features/auth/presention/screens/widget/custom_togle_button_widget.dart';
import 'package:herafi_app/features/auth/presention/screens/widget/custom_email_and_password_form.dart';
import 'package:herafi_app/features/auth/presention/screens/widget/custom_togle_user_or_provider_button_widget.dart';

class CustomSignUpBody extends StatefulWidget {
  const CustomSignUpBody({super.key, required this.isLoading});
final bool isLoading ;
  @override
  State<CustomSignUpBody> createState() => _CustomSignUpBodyState();
}

class _CustomSignUpBodyState extends State<CustomSignUpBody> {
  bool _isGoogleSignUp = true;
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  Sector _selectedSector = Sector.herafi;
  bool? _isServiceProvider;

  String? _selectedCategory;
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    isLoading = widget.isLoading;
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlueColor,
      appBar: AppBar(title: const Text('إنشاء الحساب')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                Center(child: Image.asset(AppImage.logoLight, height: 100)),
                Card(
                  margin: const EdgeInsets.all(12),
                  color: AppColors.background,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          'اختر طريقة إنشاء الحساب',
                          style: HerafiStyles.text16Bold,
                        ),
                        const SizedBox(height: 8),
                        AbsorbPointer(
                          absorbing: isLoading,
                          child: CustomTogleButtonWidget(
                            onChanged: (isGoogle) {
                              setState(() => _isGoogleSignUp = isGoogle);
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        if (_isGoogleSignUp) ...[
                          CustomTextForm(
                            text: 'الاسم بالكامل',
                            textController: _nameController,
                            kType: TextInputType.name,
                            enabled: !isLoading,
                            validator: (val) {
                              return AppValidate.name(val);
                            },
                          ),
                          const SizedBox(height: 10),
                          CustomTextForm(
                            text: 'رقم الهاتف',
                            textController: _phoneController,
                            kType: TextInputType.phone,
                            enabled: !isLoading,
                            validator: (val) {
                              return AppValidate.phone(val);
                            },
                          ),
                          const SizedBox(height: 12),
                            FormField<bool>(
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) => value == null
                              ? 'اختر نوع الحساب: عميل أو متجر'
                              : null,
                          builder: (field) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                AbsorbPointer(
                                  absorbing: isLoading,
                                  child: CustomTogleUserOrProviderButtonWidget(
                                    selectedRole: field.value,
                                    onChanged: (isProvider) {
                                      field.didChange(isProvider);
                                      setState(
                                        () => _isServiceProvider = isProvider,
                                      );
                                    },
                                  ),
                                ),
                               
                              ],
                            );
                          },
                        ),
                        ],
                      
                        if (_isServiceProvider == true) ...[
                          const SizedBox(height: 8),
                          AbsorbPointer(
                            absorbing: isLoading,
                            child: CustomServiceProviderBody(
                              selectedSector: _selectedSector,
                              onSectorChanged: (sector) {
                                setState(() {
                                  _selectedSector = sector;
                                  _selectedCategory = null;
                                });
                              },
                              onCategoryChanged: (category) {
                                setState(() => _selectedCategory = category);
                              },
                            ),
                          ),
                        ],
                        if (_isGoogleSignUp) ...[
                          const SizedBox(height: 16),

                         CustomTextForm(
                            text: 'الاسم بالكامل',
                            textController: _nameController,
                            kType: TextInputType.name,
                            enabled: !isLoading,
                            validator: (val) {
                              return AppValidate.name(val);
                            },
                          ),
                          const SizedBox(height: 10),
                          CustomTextForm(
                            text: 'رقم الهاتف',
                            textController: _phoneController,
                            kType: TextInputType.phone,
                            enabled: !isLoading,
                            validator: (val) {
                              return AppValidate.phone(val);
                            },
                          ),
                          CustomServiceProviderBody(selectedSector: _selectedSector,   onSectorChanged: (sector) {
                                setState(() {
                                  _selectedSector = sector;
                                  _selectedCategory = null;
                                });
                              },
                              onCategoryChanged: (category) {
                                setState(() => _selectedCategory = category);
                              },

                          )
                        ,
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: isLoading ? null : null,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.darkBlueColor,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : Text(
                                      'إنشاء الحساب',
                                      style: HerafiStyles.text16BoldWhite,
                                    ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:herafi_app/core/app/model/service_provider_model.dart';
import 'package:herafi_app/core/app/router/hearfi_routes.dart';
import 'package:herafi_app/core/app/theme/herafi_colors.dart';
import 'package:herafi_app/core/app/theme/herafi_style.dart';
import 'package:herafi_app/core/app/failure/failure_localization.dart';
import 'package:herafi_app/core/app/utils/app_validate.dart';
import 'package:herafi_app/core/app/utils/l10n_extension.dart';
import 'package:herafi_app/core/app/utils/localized_labels.dart';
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
      return AppValidate.phone(phone, context.l10n);
    }
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    if (_isServiceProvider && _selectedJob == null) {
      CustomSnackBarWidget.showToast(
        message: context.l10n.signUpChooseSpecialtyFirst,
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
    if (mounted) context.push(HerafiRoutes.signIn);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l10n.signUpNameLabel, style: HerafiStyles.text16Bold),
          const SizedBox(height: 4),
          CustomTextForm(
            textController: _nameController,
            pIcon: Icons.person,
            text: context.l10n.signUpNameHint,
            kType: TextInputType.name,
            validator: (value) => AppValidate.name(value, context.l10n),
          ),
          const SizedBox(height: 12),
          Text(
            context.l10n.signUpCategoryLabel,
            style: HerafiStyles.text16Bold,
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            children: [
              ChoiceChip(
                label: Text(context.l10n.signUpCustomer),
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
                label: Text(context.l10n.signUpProvider),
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
                  label: Text(sector.localizedName(context)),
                  selected: isSelected,
                  showCheckmark: true,
                  checkmarkColor: Colors.white,
                  selectedColor: Theme.of(context).colorScheme.primary,
                  labelStyle: isSelected
                      ? HerafiStyles.text16BoldWhite
                      : HerafiStyles.text16Bold,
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
            Text(
              context.l10n.signUpSpecialtyLabel,
              style: HerafiStyles.text16Bold,
            ),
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
                ? context.l10n.signUpPhoneRequiredLabel
                : context.l10n.signUpPhoneOptionalLabel,
            style: HerafiStyles.text16Bold,
          ),
          const SizedBox(height: 4),
          CustomTextForm(
            textController: _phoneController,
            pIcon: Icons.phone,
            text: context.l10n.signUpPhoneHint,
            kType: TextInputType.phone,
            validator: _validatePhone,
          ),
          const SizedBox(height: 16),
          BlocConsumer<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthError) {
                CustomSnackBarWidget.showToast(
                  message: state.failure.localizedMessage(context),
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
                    text: isLoading
                        ? context.l10n.signUpCreatingAccount
                        : context.l10n.signUpCreateAccount,
                    color: AppColors.goldColor,
                    textStyle: HerafiStyles.text20White,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(context.l10n.signUpAlreadyHaveAccount),
                      TextButton(
                        onPressed: isLoading ? null : _goToSignIn,
                        child: Text(context.l10n.signUpGoToSignIn),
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

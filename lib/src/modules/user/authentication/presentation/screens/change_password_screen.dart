import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/change_password_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/controller/auth_provider.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ChangePasswordScreen extends StatefulHookConsumerWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final password = ref.watch(authProvider);

    final currentPasswordController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();
    // final emailController = useTextEditingController();
    // ignore: non_constant_identifier_names
    final ChangePasswordFormKey = GlobalKey<FormState>();

    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(
            value: 'Change Password',
          ),
          SingleChildScrollView(
            child: Form(
              key: ChangePasswordFormKey,
              child: Column(
                children: [
                  20.ph,
                  Padding(
                    padding: AppInsets.only(left: 16.0, right: 16, bottom: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        15.ph,
                        CustomText(
                          "Current Password",
                          alignment: Alignment.centerLeft,
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.primaryBlack,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                  ),
                        ),
                        10.ph,
                        CustomTextField(
                          textCapitalization: TextCapitalization.words,
                          hint: 'Current Password',
                          controller: currentPasswordController,
                          //  validator: Validator.validateValue,
                        ),
                        20.ph,
                        CustomText(
                          "Password",
                          alignment: Alignment.centerLeft,
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.primaryBlack,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                  ),
                        ),
                        10.ph,
                        CustomTextField(
                          keyboardType: TextInputType.phone,
                          maxLength: 13,
                          hint: 'Entre Password',
                          validator: Validator.validatePass,
                          controller: passwordController,
                        ),
                        20.ph,
                        CustomText(
                          "Confrim Password",
                          alignment: Alignment.centerLeft,
                          textStyle:
                              Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.primaryBlack,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.sp,
                                  ),
                        ),
                        20.ph,
                        CustomTextField(
                          removeSpacing: true,
                          hint: 'Enter Confirm Password',
                          controller: confirmPasswordController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please confirm your password';
                            }
                            if (value != passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: AppInsets.symmetric(horizontal: 16),
                    child: PrimaryButton(
                      loader: password.hasLoader(ApiRoutes.changePassword),
                      onTap: () async {
                        if (ChangePasswordFormKey.currentState!.validate()) {
                          await password.changePassword(
                            ChangePasswordEntity(
                              newPassword: passwordController.text,
                              currentPassword: currentPasswordController.text,
                              confirmPassword: confirmPasswordController.text,
                            ),
                          );
                          FocusNode().unfocus();
                        }
                      },
                      text: 'Update Profile',
                    ),
                  ),
                  12.ph,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

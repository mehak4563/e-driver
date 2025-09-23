import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/reset_password_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/controller/auth_provider.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class CreateNewPassword extends HookConsumerWidget {
  final String email, otp;
  const CreateNewPassword({required this.email, required this.otp, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TextEditingController passwordController = useTextEditingController();
    final TextEditingController confirmPasswordController =
        useTextEditingController();

    final auth = ref.watch(authProvider);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: AppInsets.only(left: 16, right: 16, top: 6.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Create New Password',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                8.ph,
                Text(
                  'Your new password must be different from previous used password',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textColor,
                        fontWeight: FontWeight.w400,
                      ),
                ),
                36.ph,
                Text(
                  'Password',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryText,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                12.ph,
                CustomTextField(
                  controller: passwordController,
                  hint: 'Enter New Password',
                  obscureText: true,
                  validator: Validator.validatePass,
                ),
                24.ph,
                Text(
                  'Confirm Password',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primaryText,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                12.ph,
                CustomTextField(
                  controller: confirmPasswordController,
                  hint: 'Enter Confirm Password',
                  obscureText: true,
                  validator: (value) {
                    int length = value?.length ?? 0;
                    if (length <= 0) {
                      return 'Please enter your password';
                    }
                    if (length < 8) {
                      return 'Password must be at least 8 characters';
                    } else if (value != passwordController.text) {
                      return 'Password does not match';
                    } else {
                      return null;
                    }
                  },
                ),
                24.ph,
                PrimaryButton(
                  loader: auth.hasLoader(ApiRoutes.resetPassword),
                  onTap: () {
                    auth.resetPassword(ResetPasswordEntity(
                      email: email,
                      password: passwordController.text,
                      passwordConfirmation: confirmPasswordController.text,
                      otp: otp,
                    ));
                  },
                  text: 'Reset Password',
                  height: 52.h,
                  width: 343.w,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

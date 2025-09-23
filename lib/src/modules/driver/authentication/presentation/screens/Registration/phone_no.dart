import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_formaters.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/phone_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/presentation/controller/registration_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class PhoneNumberScreen extends HookConsumerWidget {
  const PhoneNumberScreen({
    super.key,
  });

  @override
  Widget build(context, ref) {
    final auth = ref.watch(driverRegistrationProvider);
    final registrationformKey = GlobalKey<FormState>();
    TextEditingController phoneNo = useTextEditingController();

    return Scaffold(
      body: Column(
        children: [
          ScreenHeaderWithButton(
            value: 'phoneNumber',
            onTap: () {
              Navigator.pop(context);
            },
          ),
          SingleChildScrollView(
            child: Padding(
              padding: AppInsets.only(left: 16, right: 16, top: 6.h),
              child: Form(
                key: registrationformKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Create Account",
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    8.ph,
                    Text(
                      "please Enter Your PhoneNumber To Sign Up",
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppColors.textFeild,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                    24.ph,
                    Text(
                      "Phone Number",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.primaryText,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    10.ph,
                    CustomTextField(
                      hint: "Enter your Number",
                      borderRadius: AppSize.border,
                      keyboardType: TextInputType.phone,
                      borderColor: AppColors.appColor2,
                      maxLength: 12,
                      fillColor: AppColors.primaryWhite,
                      controller: phoneNo,
                      inputformater: [
                        NoSpaceFormatter(),
                        FilteringTextInputFormatter.digitsOnly,
                        DynamicLengthFormatter(
                          maxLengthFor0: 11,
                          maxLengthFor9: 12,
                        ),
                        PhoneNumberFormatter(),
                      ],
                      textCapitalization: TextCapitalization.none,
                      validator: Validator.validateMobile,
                      prefixIcon: const Icon(
                        Icons.call,
                        color: AppColors.appColor2,
                      ),
                    ),
                    64.ph,
                    PrimaryButton(
                      loader: auth.hasLoader(ApiRoutes.phoneRegistration),
                      onTap: () {
                        if (registrationformKey.currentState!.validate()) {
                          auth.phoneRegistration(
                            PhoneRegistrationEntity(phone: phoneNo.text),
                          );
                          FocusNode().unfocus();
                        }
                      },
                      text: 'Sign Up',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

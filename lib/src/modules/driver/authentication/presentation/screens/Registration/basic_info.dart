import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_formaters.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/basic_info_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/presentation/widget/text_feild.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../../components/custom_containor.dart';
import '../../../../../../components/image_box.dart';
import '../../../../../../components/primary_button.dart';
import '../../controller/registration_provider.dart';

class BasicInfoScreen extends HookConsumerWidget {
  final String phoneNo;

  const BasicInfoScreen({
    super.key,
    required this.phoneNo,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GlobalKey<FormState> basicInfoFormKey = GlobalKey<FormState>();
    TextEditingController fullName = useTextEditingController();
    TextEditingController email = useTextEditingController();
    TextEditingController phoneNumber = useTextEditingController();
    TextEditingController password = useTextEditingController();
    TextEditingController confirmpassword = useTextEditingController();

    final register = ref.watch(driverRegistrationProvider);

    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(value: 'Basic Info'),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: AppInsets.all(all: 16.0),
                child: Form(
                  key: basicInfoFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomContainer(
                        //  height: 295.h,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ImageBox(
                              text: 'Click to upload Profile picture',
                              onTap: () {
                                register.captureImage(context);
                              },
                              pickedFile: register.loadedImage,
                            ),
                            //  10.ph,
                          ],
                        ),
                      ),
                      10.ph,
                      CustomContainer(
                        height: 120,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              'Driver name',
                              textStyle: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            8.ph,
                            CustomTextField(
                              hint: Strings.name,
                              borderColor: AppColors.appColor2,
                              controller: fullName,
                              textCapitalization: TextCapitalization.words,
                              validator: Validator.validateValue,
                              borderRadius: AppSize.border,
                              prefixIcon: const Icon(
                                Icons.person_2_outlined,
                                color: AppColors.appColor2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      10.ph,
                      CustomContainer(
                        height: 120,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              'Email',
                              textStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            10.ph,
                            CustomTextField(
                              keyboardType: TextInputType.emailAddress,
                              hint: Strings.emailAddress,
                              borderColor: AppColors.appColor2,
                              controller: email,
                              textCapitalization: TextCapitalization.words,
                              removeSpacing: true,
                              validator: Validator.validateEmail,
                              borderRadius: AppSize.border,
                              prefixIcon: const Icon(
                                Icons.email_outlined,
                                color: AppColors.appColor2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      10.ph,
                      CustomContainer(
                        height: 120,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              'Password',
                              textStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            10.ph,
                            DefaultTextField(
                              obscureText: true,
                              fieldName: Strings.password,
                              controller: password,
                              textCapitalization: TextCapitalization.words,
                              removeSpacing: true,
                              validator: Validator.validatePass,
                              prefixIcon: const Icon(
                                Icons.password_outlined,
                                color: AppColors.appColor2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      10.ph,
                      CustomContainer(
                        height: 120,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              'Confrim Password',
                              textStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            10.ph,
                            DefaultTextField(
                                obscureText: true,
                                fieldName: Strings.password,
                                controller: confirmpassword,
                                textCapitalization: TextCapitalization.words,
                                removeSpacing: true,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return Strings.fieldRequired;
                                  }
                                  if (value != password.text) {
                                    return Strings.passwordMismatch;
                                  }
                                  return null;
                                },
                                //  validator: Validator.validatePass,
                                prefixIcon: const Icon(
                                  Icons.password_outlined,
                                  color: AppColors.appColor2,
                                )),
                          ],
                        ),
                      ),
                      10.ph,
                      CustomContainer(
                        height: 120,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              "Mobile Number",
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            10.ph,
                            CustomTextField(
                              hint: phoneNo,
                              borderRadius: AppSize.border,
                              keyboardType: TextInputType.phone,
                              borderColor: AppColors.appColor2,
                              maxLength: 12,
                              fillColor: AppColors.primaryWhite,
                              controller: phoneNumber,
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
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: AppInsets.all(all: 16.0),
            child: PrimaryButton(
              loader: register.hasLoader(ApiRoutes.basicInformation),
              onTap: () async {
                if (basicInfoFormKey.currentState!.validate()) {
                  await register
                      .basicInfo(
                          entity: BasicInfoEntity(
                              name: fullName.text,
                              phone: phoneNumber.text,
                              email: email.text,
                              password: password.text,
                              confirmPassword: confirmpassword.text),
                          imagePath: register.pickedImage?.path ?? '')
                      .then(
                    (value) {
                      Future.microtask(() {
                        ref
                            .read(driverRegistrationProvider)
                            .getRegistration(phoneNumber: phoneNo);
                      });
                    },
                  );
                  FocusNode().unfocus();
                }
              },
              text: 'SAVE',
            ),
          ),
        ],
      ),
    );
  }
}

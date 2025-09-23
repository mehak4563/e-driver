import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_formaters.dart';
import 'package:edriver_updated/src/core/utils/app_helpers.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/license_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../../../components/custom_containor.dart';
import '../../../../../../components/image_box.dart';
import '../../../../../../components/primary_button.dart';
import '../../../../../../components/value_box.dart';
import '../../controller/registration_provider.dart';

class LicenseScreen extends HookConsumerWidget {
  final String phoneNo;

  const LicenseScreen({
    super.key,
    required this.phoneNo,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    //var phone = TextEditingController();
    TextEditingController license = useTextEditingController();

    final register = ref.watch(driverRegistrationProvider);
    final dateFormat = DateFormat('dd/MM/yyyy');

    var source = ref.watch(driverRegistrationProvider);
    final GlobalKey<FormState> licenseFormKey = GlobalKey<FormState>();
    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(
            value: 'License',
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: AppInsets.all(all: 16.0),
                child: Form(
                  key: licenseFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomContainer(
                        height: 119,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              "Driving License Number",
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.textSize,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            9.ph,
                            CustomTextField(
                              hint: Strings.drivingLicenseNumber,
                              borderRadius: AppSize.border,
                              borderColor: AppColors.appColor2,
                              keyboardType: TextInputType.phone,
                              fillColor: AppColors.primaryWhite,
                              controller: license,
                              removeSpecialCharacter: true,
                              textCapitalization: TextCapitalization.none,
                              inputformater: [
                                FilteringTextInputFormatter.digitsOnly,
                                LicenseInputFormatter(),
                              ],
                            ),
                          ],
                        ),
                      ),
                      10.ph,
                      Row(
                        children: [
                          CustomText(
                            "Issue Date",
                            alignment: Alignment.topLeft,
                            textStyle: TextStyle(
                              fontSize: AppSize.textSize,
                              fontWeight: FontWeight.bold,
                              color: AppColors.title.withOpacity(0.5),
                            ),
                          ),
                          100.pw,
                          CustomText(
                            "Expiry Date",
                            alignment: Alignment.topLeft,
                            textStyle: TextStyle(
                              fontSize: AppSize.textSize,
                              fontWeight: FontWeight.bold,
                              color: AppColors.title.withOpacity(0.5),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: ValueListenableBuilder<DateTime?>(
                              valueListenable: register.licenseIssueDate,
                              builder: (context, value, child) {
                                return ValueBox(
                                  value: value != null
                                      ? '${value.day}/${value.month}/${value.year}'
                                      : "Date",
                                  icon: CupertinoIcons.calendar_today,
                                  iconColor: AppColors.appColor2,
                                  onTap: () async {
                                    final date =
                                        await AppHelpers.pickDate(context);
                                    if (date != null) {
                                      register.setLicenseIssueDate(date);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          6.pw,
                          Expanded(
                            child: ValueListenableBuilder<DateTime?>(
                              valueListenable: register.licenseExpiryDate,
                              builder: (context, value, child) {
                                return ValueBox(
                                  value: value != null
                                      ? '${value.day}/${value.month}/${value.year}'
                                      : "Date",
                                  icon: CupertinoIcons.calendar_today,
                                  iconColor: AppColors.appColor2,
                                  onTap: () async {
                                    final date =
                                        await AppHelpers.pickDate(context);
                                    if (date != null) {
                                      register.setLicenseExpiryDate(date);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      10.ph,
                      CustomContainer(
                        height: 270,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              "Front Side of Card",
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.textSize,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            9.ph,
                            ImageBox(
                              icon: Icons.image_outlined,
                              text: 'Click to Upload Front Side of Card',
                              onTap: () {
                                source.captureImageLicenseFront(context);
                              },
                              pickedFile: source.loadedImageLicenseFront,
                            ),
                          ],
                        ),
                      ),
                      10.ph,
                      // Email Field
                      CustomContainer(
                        height: 270,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              "Back Side of Card",
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.textSize,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            9.ph,
                            ImageBox(
                              icon: Icons.image_outlined,
                              text: 'Click to Upload Back Side of Card',
                              onTap: () {
                                source.captureLicenseBack(context);
                              },
                              pickedFile: source.loadedImageLicenseBack,
                            ),
                          ],
                        ),
                      ),

                      //
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: AppInsets.all(all: 16.0),
            child: PrimaryButton(
              loader: register.hasLoader(ApiRoutes.postLicense),
              onTap: () async {
                if (licenseFormKey.currentState!.validate()) {
                  if (kDebugMode) {
                    print('===============================================');
                  }
                  if (kDebugMode) {
                    print('phone number: $phoneNo');
                  }
                  await register
                      .postLicense(
                          entity: LicenseEntity(
                            phone: phoneNo,
                            // phone: ,
                            licenseNumber: license.text,
                            issueDate: register.licenseIssueDate.value != null
                                ? dateFormat
                                    .format(register.licenseIssueDate.value!)
                                : null,
                            expireDate: register.licenseExpiryDate.value != null
                                ? dateFormat
                                    .format(register.licenseExpiryDate.value!)
                                : null,
                          ),
                          licenseFrontImage:
                              register.pickedImageLicenseFront?.path ?? '',
                          licenseBackImage:
                              register.pickedImageLicenseBack?.path ?? '')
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

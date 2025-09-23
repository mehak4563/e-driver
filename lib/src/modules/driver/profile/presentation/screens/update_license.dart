import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/custom_containor.dart';
import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/components/value_box.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_formaters.dart';
import 'package:edriver_updated/src/core/utils/app_helpers.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_license_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/provider/profile_provider.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/widgets/driver_image_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

class UpdateLicense extends HookConsumerWidget {
  const UpdateLicense({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);
    final profileProviderNotifier = ref.read(profileProvider.notifier);
    final identification = profileState.profileData?.data?.identification;
    final license = identification?.license;
    final licenseController = useTextEditingController();
    final dateFormat = DateFormat('dd/MM/yyyy');

    useEffect(() {
      Future.microtask(() {
        profileProviderNotifier.getProfile();
        licenseController.text = (profileState
                .profileData?.data?.identification?.license?.licenseNumber ??
            "");
        if (license?.issueDate != null) {
          profileState.setLicenseIssueDate(license!.issueDate!);
        }

        if (license?.expiryDate != null) {
          profileState.setLicenseExpiryDate(license!.expiryDate!);
        }
      });
      return null;
    }, []);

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
                              controller: licenseController,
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
                              valueListenable: profileState.licenseIssueDate,
                              builder: (context, value, child) {
                                return ValueBox(
                                  value: value != null
                                      ? '${value.day}/${value.month}/${value.year}'
                                      : 'Select Date',
                                  icon: CupertinoIcons.calendar_today,
                                  iconColor: AppColors.appColor2,
                                  onTap: () async {
                                    final date =
                                        await AppHelpers.pickDate(context);
                                    if (date != null) {
                                      profileState.setLicenseIssueDate(date);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          6.pw,
                          Expanded(
                            child: ValueListenableBuilder<DateTime?>(
                              valueListenable: profileState.licenseExpiryDate,
                              builder: (context, value, child) {
                                return ValueBox(
                                  value: value != null
                                      ? '${value.day}/${value.month}/${value.year}'
                                      : 'Select Date',
                                  icon: CupertinoIcons.calendar_today,
                                  iconColor: AppColors.appColor2,
                                  onTap: () async {
                                    final date =
                                        await AppHelpers.pickDate(context);
                                    if (date != null) {
                                      profileState.setLicenseExpiryDate(date);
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
                            DriverImageBox(
                              profileImage: license?.licenseFront,
                              icon: Icons.image_outlined,
                              text: 'Click to Upload Front Side of Card',
                              onTap: () {
                                profileState.captureImageLicenseFront(context);
                              },
                              pickedFile: profileState.loadedImageLicenseFront,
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
                            DriverImageBox(
                              profileImage: license?.licenseBack,
                              icon: Icons.image_outlined,
                              text: 'Click to Upload Back Side of Card',
                              onTap: () {
                                profileState.captureLicenseBack(context);
                              },
                              pickedFile: profileState.loadedImageLicenseBack,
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
              loader: profileState.hasLoader(ApiRoutes.updateLicense),
              onTap: () async {
                if (licenseFormKey.currentState!.validate()) {
                  if (kDebugMode) {
                    print('===============================================');
                  }
                  await profileState.postLicense(
                      entity: UpdateLicenseEntity(
                        issueDate: profileState.licenseIssueDate.value != null
                            ? dateFormat
                                .format(profileState.licenseIssueDate.value!)
                            : null,
                        expiryDate: profileState.licenseExpiryDate.value != null
                            ? dateFormat
                                .format(profileState.licenseExpiryDate.value!)
                            : null,
                        // phone: ,
                        licenseNumber: licenseController.text,
                      ),
                      licenseFrontImage:
                          profileState.pickedImageLicenseFront?.path ?? '',
                      licenseBackImage:
                          profileState.pickedImageLicenseBack?.path ?? '');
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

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
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_cnic_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/provider/profile_provider.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/widgets/driver_image_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

class UpdateCnicScreen extends HookConsumerWidget {
  const UpdateCnicScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);
    final profileProviderNotifier = ref.read(profileProvider.notifier);
    final identification = profileState.profileData?.data?.identification;
    final cnic = identification?.cnic;
    final cnicController = useTextEditingController();
    final dateFormat = DateFormat('dd/MM/yyyy');

    useEffect(() {
      Future.microtask(() {
        profileProviderNotifier.getProfile();
        cnicController.text =
            (profileState.profileData?.data?.identification?.cnic?.cnicNumber ??
                "");
        if (cnic?.issueDate != null) {
          profileState.setCnicIssueDate(cnic!.issueDate!);
        }

        if (cnic?.expiryDate != null) {
          profileState.setCnicExpiryDate(cnic!.expiryDate!);
        }
      });
      return null;
    }, []);

    final GlobalKey<FormState> licenseFormKey = GlobalKey<FormState>();
    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(
            value: 'CNIC Details',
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
                              "CNIC Number",
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.textSize,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            9.ph,
                            CustomTextField(
                              hint: Strings.nic,
                              borderRadius: AppSize.border,
                              borderColor: AppColors.appColor2,
                              keyboardType: TextInputType.phone,
                              fillColor: AppColors.primaryWhite,
                              controller: cnicController,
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
                              valueListenable: profileState.cnicIssueDate,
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
                                      profileState.setCnicIssueDate(date);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          6.pw,
                          Expanded(
                            child: ValueListenableBuilder<DateTime?>(
                              valueListenable: profileState.cnicExpiryDate,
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
                                      profileState.setCnicExpiryDate(date);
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
                              profileImage: cnic?.cnicFront,
                              icon: Icons.image_outlined,
                              text: 'Click to Upload Front Side of Card',
                              onTap: () {
                                profileState.captureImageNicFront(context);
                              },
                              pickedFile: profileState.loadedImageNicFront,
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
                              profileImage: cnic?.cnicBack,
                              icon: Icons.image_outlined,
                              text: 'Click to Upload Back Side of Card',
                              onTap: () {
                                profileState.captureImageNicBack(context);
                              },
                              pickedFile: profileState.loadedImageNicBack,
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
              loader: profileState.hasLoader(ApiRoutes.updateCnic),
              onTap: () async {
                if (licenseFormKey.currentState!.validate()) {
                  if (kDebugMode) {
                    print('===============================================');
                  }
                  await profileState.updateCnic(
                      entity: UpdateCnicEntity(
                        // phone: ,
                        cnicNumber: cnicController.text,
                        issueDate: profileState.cnicIssueDate.value != null
                            ? dateFormat
                                .format(profileState.cnicIssueDate.value!)
                            : null,
                        expiryDate: profileState.cnicExpiryDate.value != null
                            ? dateFormat
                                .format(profileState.cnicExpiryDate.value!)
                            : null,
                      ),
                      cnicFrontImage:
                          profileState.pickedImageNicFront?.path ?? '',
                      cnicBackImage:
                          profileState.pickedImageNicBack?.path ?? '');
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

import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/value_box.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_formaters.dart';
import 'package:edriver_updated/src/core/utils/app_helpers.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import '../../../../../../core/utils/app_size.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/cnic_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../../components/custom_containor.dart';
import '../../../../../../components/image_box.dart';
import '../../../../../../components/primary_button.dart';
import '../../controller/registration_provider.dart';

class NicCardScreen extends HookConsumerWidget {
  final String phoneNo;
  const NicCardScreen({
    super.key,
    required this.phoneNo,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final GlobalKey<FormState> nicFormKey = GlobalKey<FormState>();
    TextEditingController nicController = useTextEditingController();

    final register = ref.watch(driverRegistrationProvider);
    final dateFormat = DateFormat('dd/MM/yyyy');

    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(value: 'CNIC'),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: AppInsets.all(all: 16.0),
                child: Form(
                  key: nicFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomContainer(
                        height: 120,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              'NIC Number',
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.textSize,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            10.ph,
                            CustomTextField(
                              borderColor: AppColors.appColor2,
                              hint: Strings.nic,
                              keyboardType: TextInputType.phone,
                              fillColor: AppColors.primaryWhite,
                              controller: nicController,
                              borderRadius: AppSize.border,
                              textCapitalization: TextCapitalization.none,
                              removeSpecialCharacter: true,
                              inputformater: [
                                FilteringTextInputFormatter.digitsOnly,
                                CNICInputFormatter(),
                              ],
                              prefixIcon: const Icon(
                                Icons.credit_card,
                                color: AppColors.appColor2,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: ValueListenableBuilder<DateTime?>(
                              valueListenable: register.cnicIssueDate,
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
                                      register.setCnicIssueDate(date);
                                    }
                                  },
                                );
                              },
                            ),
                          ),
                          6.pw,
                          Expanded(
                            child: ValueListenableBuilder<DateTime?>(
                              valueListenable: register.cnicExpiryDate,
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
                                      register.setCnicExpiryDate(date);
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
                        height: 280,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              'Front side of NIC Card',
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.textSize,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            10.ph,
                            ImageBox(
                              icon: Icons.image_outlined,
                              text: 'Click to Upload Front Side of Card',
                              onTap: () {
                                register.captureImageNicFront(context);
                              },
                              pickedFile: register.loadedImageNicFront,
                            ),
                          ],
                        ),
                      ),
                      10.ph,
                      CustomContainer(
                        height: 290,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              'Back side of NIC Card',
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.textSize,
                                fontWeight: FontWeight.bold,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            10.ph,
                            ImageBox(
                              icon: Icons.image_outlined,
                              text: 'Click to Upload Back Side of Card',
                              onTap: () {
                                register.captureImageNicBack(context);
                              },
                              pickedFile: register.loadedImageNicBack,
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
            padding: const EdgeInsets.all(16.0),
            child: PrimaryButton(
              loader: register.hasLoader(ApiRoutes.cnic),
              onTap: () async {
                if (nicFormKey.currentState!.validate()) {
                  if (kDebugMode) {
                    print('===============================================');
                  }
                  if (kDebugMode) {
                    print('phone number: $phoneNo');
                  }
                  await register
                      .cnic(
                          entity: CnicEntity(
                            phone: phoneNo,
                            // phone: ,
                            cnicNumber: nicController.text,

                            issueDate: register.cnicIssueDate.value != null
                                ? dateFormat
                                    .format(register.cnicIssueDate.value!)
                                : null,
                            expireDate: register.cnicExpiryDate.value != null
                                ? dateFormat
                                    .format(register.cnicExpiryDate.value!)
                                : null,
                          ),
                          cnicFrontImage:
                              register.pickedImageNicFront?.path ?? '',
                          cnicBackImage:
                              register.pickedImageNicBack?.path ?? '')
                      .then((value) {
                    Future.microtask(() {
                      ref
                          .read(driverRegistrationProvider)
                          .getRegistration(phoneNumber: phoneNo);
                    });
                  });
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

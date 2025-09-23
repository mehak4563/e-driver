// ignore_for_file: unused_local_variable
import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/custom_containor.dart';
import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/driver/authentication/presentation/controller/registration_provider.dart';
import 'package:edriver_updated/src/modules/driver/job_post/presentation/widget/searchable_down.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_bankdetails_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/provider/profile_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UpdateBankDetailsScreen extends HookConsumerWidget {
  const UpdateBankDetailsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bankDetails = ref.watch(profileProvider);
    final profileProviderNotifier = ref.read(profileProvider.notifier);
    final identification = bankDetails.profileData?.data?.identification;
    final bank = identification?.bankDetails;
    final accountNumber = useTextEditingController();
    final GlobalKey<FormState> bankDetailsFormKey = GlobalKey<FormState>();
    var driver = ref.watch(driverRegistrationProvider);
    if (kDebugMode) {
      print(bank?.bankName ?? 'csc');
    }

    useEffect(() {
      Future.microtask(() {
        ref.read(driverRegistrationProvider).getBankDetails();
        profileProviderNotifier.getProfile();
        accountNumber.text = (bankDetails.profileData?.data?.identification
                ?.bankDetails?.accountNumber ??
            "");
      });
      return null;
    }, []);

    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(
            value: 'Bank Details',
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: AppInsets.all(all: 16.0),
                child: Form(
                  key: bankDetailsFormKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomText(
                              "Select Bank",
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.textSize,
                                fontWeight: FontWeight.w400,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            8.ph,
                            EditableDropdown(
                              items: driver.bankDetailsData?.data?.banks
                                      ?.map((bank) => bank.bankName)
                                      .whereType<String>()
                                      .toList() ??
                                  [],
                              hintText: 'Select Bank',
                              entryHint: 'Enter Bank Name',
                              value:
                                  driver.selectedBank.value ?? bank?.bankName,
                              onChanged: (String? newValue) {
                                driver.selectedBank.value = newValue;
                              },
                              onCustomEntry: (customValue) {
                                if (!driver.banks.contains(customValue)) {
                                  driver.banks.add(customValue);
                                }
                                driver.selectedBank.value = customValue;
                              },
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
                              "Account Number",
                              alignment: Alignment.topLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.textSize,
                                fontWeight: FontWeight.w400,
                                color: AppColors.title.withOpacity(0.5),
                              ),
                            ),
                            10.ph,
                            CustomTextField(
                              hint: Strings.account,
                              borderColor: AppColors.appColor2,

                              keyboardType: TextInputType.phone,
                              maxLength: 14,
                              fillColor: AppColors.primaryWhite,
                              controller: accountNumber,
                              borderRadius: AppSize.border,
                              textCapitalization: TextCapitalization.none,
                              validator: Validator.validateAccountNumber,
                              removeSpecialCharacter: true,
                              // inputformater: [
                              //   FilteringTextInputFormatter.digitsOnly,
                              //   AccountNumberFormatter(),
                              // ],
                            ),
                          ],
                        ),
                      ),
                      20.ph,
                      PrimaryButton(
                        loader:
                            bankDetails.hasLoader(ApiRoutes.updateBankDetails),
                        onTap: () async {
                          if (bankDetailsFormKey.currentState!.validate()) {
                            await bankDetails.updateBankDetails(
                              UpdateBankDetailsEntity(
                                bankName: bank?.bankName ??
                                    driver.selectedBank.value ??
                                    '',
                                accountNumber: accountNumber.text,
                              ),
                            );
                            FocusNode().unfocus();
                          }
                        },
                        text: 'SAVE',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

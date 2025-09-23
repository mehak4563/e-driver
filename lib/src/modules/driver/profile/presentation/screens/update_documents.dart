import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/custom_containor.dart';
import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/image_box.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/components/value_box.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_enums.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_formaters.dart';
import 'package:edriver_updated/src/core/utils/app_helpers.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/driver/authentication/presentation/controller/registration_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UpdateDocumentScreen extends ConsumerWidget {
  final DocumentType documentType;

  const UpdateDocumentScreen({Key? key, required this.documentType})
      : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // var phone = TextEditingController();

    var source = ref.watch(driverRegistrationProvider);
    final selectedBank = ValueNotifier<String?>(null);
    final List<String> banks = [
      'Mezan',
      'UBL',
      'Habib bank limited',
    ];
    var accountNumber = TextEditingController();

    String title;
    List<Widget> fields = [];
    //  var licence = TextEditingController();
    //   final endDate = ValueNotifier<DateTime?>(null);
    //   final startDate = ValueNotifier<DateTime?>(null);
    //  // var cnic = TextEditingController();

    switch (documentType) {
      case DocumentType.license:
        title = 'Update License';
        fields = [
          CustomText(
            "Driving License",
            alignment: Alignment.topLeft,
            textStyle: TextStyle(
              fontSize: AppSize.textSize,
              fontWeight: FontWeight.bold,
              color: AppColors.title.withOpacity(0.5),
            ),
          ),
          10.ph,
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
                  controller: source.licenseNumberController,
                  removeSpecialCharacter: true,
                  textCapitalization: TextCapitalization.none,
                  //  validator: Validator.validateLicense,
                  inputformater: [
                    FilteringTextInputFormatter.digitsOnly,
                    LicenseInputFormatter(),
                  ],
                  // prefixIcon: const Icon(
                  //   Icons.licence,
                  //   color: AppColors.appColor2,
                  // )
                ),
              ],
            ),
          ),
          20.ph,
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
          10.ph,
          Row(
            children: [
              Expanded(
                child: ValueListenableBuilder<DateTime?>(
                  valueListenable: source.licenseIssueDate,
                  builder: (context, value, child) {
                    return ValueBox(
                      value: value != null
                          ? '${value.day}/${value.month}/${value.year}'
                          : "Date",
                      icon: CupertinoIcons.calendar_today,
                      iconColor: AppColors.appColor2,
                      onTap: () async {
                        final date = await AppHelpers.pickDate(context);
                        if (date != null) {
                          source.setLicenseIssueDate(date);
                        }
                      },
                    );
                  },
                ),
              ),
              6.pw,
              Expanded(
                child: ValueListenableBuilder<DateTime?>(
                  valueListenable: source.licenseExpiryDate,
                  builder: (context, value, child) {
                    return ValueBox(
                      value: value != null
                          ? '${value.day}/${value.month}/${value.year}'
                          : "Date",
                      icon: CupertinoIcons.calendar_today,
                      iconColor: AppColors.appColor2,
                      onTap: () async {
                        final date = await AppHelpers.pickDate(context);
                        if (date != null) {
                          source.setLicenseExpiryDate(date);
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
        ];
        break;
      case DocumentType.nic:
        title = 'Update NIC';
        fields = [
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
            //  maxLength: 15,
            fillColor: AppColors.primaryWhite,
            controller: source.nicController,
            borderRadius: AppSize.border,
            textCapitalization: TextCapitalization.none,
            //  validator: Validator.validateCNIC,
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
                    source.captureImageNicFront(context);
                  },
                  pickedFile: source.loadedImageNicFront,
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
                    source.captureImageNicBack(context);
                  },
                  pickedFile: source.loadedImageNicBack,
                ),
              ],
            ),
          ),
        ];
        break;
      case DocumentType.bank:
        title = 'Update Bank Details';
        fields = [
          CustomContainer(
            height: 120,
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
                DropdownButtonFormField<String>(
                  value: selectedBank.value,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppSize.border),
                    ),
                  ),
                  hint: const Text('Select Bank'),
                  onChanged: (String? newValue) {
                    selectedBank.value = newValue;
                  },
                  items: banks.map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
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
        ];
        break;
    }

    return Scaffold(
      // appBar: AppBar(title: Text(title)),
      body: Column(
        children: [
          ScreenHeader(showLogo: false, value: title),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    ...fields,
                    //  const Spacer(),
                    // ElevatedButton(
                    //   onPressed: () {
                    //     // Save logic
                    //     Navigator.pop(context);
                    //   },
                    //   child: const Text('Save'),
                    // ),
                    10.ph,
                    PrimaryButton(
                      textColor: AppColors.primaryWhite,
                      text: 'Update',
                      onTap: () {
                        Navigator.pop(context);
                      },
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

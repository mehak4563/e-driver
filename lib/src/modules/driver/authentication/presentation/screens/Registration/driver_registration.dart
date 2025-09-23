// import 'package:edriver/src/core/utils/app_exports.dart';
// import 'package:edriver/src/core/utils/app_extensions.dart';
// import 'package:edriver/src/modules/driver/authentication/presentation/controller/registration_provider.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import '../../../../../../components/bottom_rounded_header.dart';
// import '../../../../../../components/custom_text.dart';
// import '../../../../../../components/custom_textfield.dart';
// import '../../../../../../components/image_box.dart';
// import '../../../../../../components/primary_button.dart';
// import '../../../../../../components/prompts.dart';
// import '../../../../../../components/value_box.dart';
// import '../../../../../../core/theme/app_colors.dart';
// import '../../../../../../core/theme/app_textstyles.dart';
// import '../../../../../../core/utils/app_formaters.dart';
// import '../../../../../../core/utils/app_helpers.dart';
// import '../../../../../../core/utils/app_routers.dart';
// import '../../../../../../core/utils/app_size.dart';
// import '../../../../../../core/utils/app_strings.dart';
// import '../../../../../../core/utils/app_validators.dart';
// import '../../../../../user/home/presentation/screens/home_screen.dart';
// import '../../../../../user/map/presentation/screens/currentlocation_screen.dart';
// import '../../../../dashboard/presentataion/screens/dashboard.dart';
// import '../../../../map/presentation/screens/currentlocation_screen.dart';
//
// class DriverRegistration extends HookConsumerWidget {
//   final String? address;
//   final double? latitude;
//   final double? longitude;
//
//   const  DriverRegistration({
//     super.key,
//     this.address,
//     this.latitude,
//     this.longitude,
//   });
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     // Define controllers
//     var email = useTextEditingController();
//     var name = useTextEditingController();
//     var phone = useTextEditingController();
//     var cnic = useTextEditingController();
//     var accountNumber = useTextEditingController();
//     var addressController = useTextEditingController();
//
//     if (address != null) {
//       addressController.text = address!;
//     }
//
//     final startDate = useState<DateTime?>(null);
//     var source = ref.watch(driverRegistrationProvider);
//    // var register = ref.watch(driverRegistrationProvider);
//
//     final selectedBank = useState<String?>(null);
//     final List<String> banks = [
//       'Mezan',
//       'UBL',
//       'Habib bank limited',
//     ];
//
//     final endDate = useState<DateTime?>(null);
//
//     return Scaffold(
//       body: Stack(
//         alignment: Alignment.center,
//         children: [
//           SingleChildScrollView(
//             keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
//             child: Column(
//               children: [
//                 const ScreenHeaderWithButton(
//                   value: 'Driver Registration',
//                 ),
//                 18.ph,
//                 Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 24.sp),
//                   child:Form(
//                   key: source.registrationFormKey,
//                     child: Column(
//                       children: [
//                         CustomText(
//                           "",
//                           alignment: Alignment.center,
//                           textStyle: AppTextStyles.middleBlackBoldTextStyle,
//                         ),
//                         CustomText(
//                           "Driver Name",
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//                           ),
//                         ),
//                         CustomTextField(
//                           hint: Strings.name,
//                           controller: name,
//                           textCapitalization: TextCapitalization.words,
//                           validator: Validator.validateValue,
//                           borderRadius: AppSize.border,
//                         ),
//                         10.ph,
//                         CustomText(
//                           "Email Address",
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//
//                           ),
//                         ),
//                         CustomTextField(
//                           hint: Strings.emailAddress,
//                           controller: email,
//                           textCapitalization: TextCapitalization.none,
//                           validator: Validator.validateEmail,
//                           borderRadius: AppSize.border,
//                           removeSpacing: true,
//                         ),
//                         10.ph,
//                         CustomText(
//                           "Mobile Number",
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//                           ),
//                         ),
//                         CustomTextField(
//                           hint: Strings.number,
//                           borderRadius: AppSize.border,
//                           keyboardType: TextInputType.phone,
//                           maxLength: 12,
//                           fillColor: AppColors.primaryWhite,
//                           controller: phone,
//                           inputformater: [
//                             NoSpaceFormatter(),
//                             FilteringTextInputFormatter.digitsOnly,
//                             DynamicLengthFormatter(
//                                 maxLengthFor0: 11, maxLengthFor9: 12),
//                             PhoneNumberFormatter(),
//                           ],
//                           textCapitalization: TextCapitalization.none,
//                           validator: Validator.validateMobile,
//                         ),
//                         10.ph,
//                     CustomTextField(
//                       hint: addressController.text.isNotEmpty
//                           ? addressController.text
//                           : 'Address',
//                       controller: addressController,
//                       borderRadius: 10,
//                       textCapitalization: TextCapitalization.none,
//                       prefixIcon: const Icon(
//                         Icons.location_on,
//                         color: AppColors.logoColor,
//                       ),
//                     ),
//                     // const SizedBox(height: 10),
//                     // PrimaryButton(
//                     //   onTap: () {
//                     //     AppRouter.push(const UserCurrentLocation());
//                     //   },
//                     //   text: "Address",
//                     //   borderRadius: 20.r,
//                     //     ),
//
//
//                         10.ph,
//                         CustomText(
//                           'NIC Number',
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//                           ),
//                         ),
//                         CustomTextField(
//                           hint: Strings.nic,
//                           keyboardType: TextInputType.phone,
//                           maxLength: 15,
//                           fillColor: AppColors.primaryWhite,
//                           controller: cnic,
//                           borderRadius: AppSize.border,
//                           textCapitalization: TextCapitalization.none,
//                           validator: Validator.validateCNIC,
//                           inputformater: [
//                             FilteringTextInputFormatter.digitsOnly,
//                             CNICInputFormatter(),
//                           ],
//                         ),
//                         10.ph,
//                         CustomText(
//                           'Front side of NIC Card',
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//                           ),
//                         ),
//                         ImageBox(
//                           text: 'Click to Upload Front Side of Card',
//                           onTap: () {
//                             source.captureImageNicFront();
//                           },
//                           pickedFile: source.loadedImageNicFront,
//                         ),
//                         10.ph,
//                         CustomText(
//                           'Back side of NIC Card',
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//                           ),
//                         ),
//                         ImageBox(
//                           text: 'Click to Upload Back Side of Card',
//                           onTap: () {
//                             source.captureImageNicBack();
//                           },
//                           pickedFile: source.loadedImageNicBack,
//                         ),
//                         10.ph,
//                         CustomText(
//                           "Driving License Number",
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//                           ),
//                         ),
//                         CustomTextField(
//                           hint: Strings.drivingLicenseNumber,
//                           borderRadius: AppSize.border,
//                           keyboardType: TextInputType.phone,
//                           maxLength: 12,
//                           fillColor: AppColors.primaryWhite,
//                           controller: phone,
//                           inputformater: [
//                             NoSpaceFormatter(),
//                             FilteringTextInputFormatter.digitsOnly,
//                             DynamicLengthFormatter(
//                                 maxLengthFor0: 11, maxLengthFor9: 12),
//                             PhoneNumberFormatter(),
//                           ],
//                           textCapitalization: TextCapitalization.none,
//                           validator: Validator.validateMobile,
//                         ),
//                         10.ph,
//                         Row(
//                           children: [
//                             CustomText(
//                               "Issue Date",
//                               alignment: Alignment.topLeft,
//                               textStyle: TextStyle(
//                                 fontSize: AppSize.textSize,
//                                 fontWeight: FontWeight.w400,
//                                 color: AppColors.title.withOpacity(0.5),
//                               ),
//                             ),
//                             95.pw,
//                             CustomText(
//                               "Expiry Date",
//                               alignment: Alignment.topLeft,
//                               textStyle: TextStyle(
//                                 fontSize: AppSize.textSize,
//                                 fontWeight: FontWeight.w400,
//                                 color: AppColors.title.withOpacity(0.5),
//                               ),
//                             ),
//                           ],
//                         ),
//                         Row(
//                           children: [
//                             Expanded(
//                               child: ValueBox(
//                                 value: startDate.value != null
//                                     ? '${startDate.value!.day}/${startDate.value!.month}/${startDate.value!.year}'
//                                     : "Date",
//                                 icon: CupertinoIcons.calendar_today,
//                                 onTap: () => AppHelpers.handleDateTimePicker(
//                                   context,
//                                   startDate,
//                                   true,
//                                 ),
//                               ),
//                             ),
//                             6.pw,
//                             Expanded(
//                               child: ValueBox(
//                                 value: endDate.value != null
//                                     ? '${endDate.value!.day}/${endDate.value!.month}/${endDate.value!.year}'
//                                     : "Date",
//                                 icon: CupertinoIcons.calendar_today,
//                                 onTap: () => AppHelpers.handleDateTimePicker(
//                                   context,
//                                   endDate,
//                                   true,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         10.ph,
//                         CustomText(
//                           "Front Side of Card",
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//                           ),
//                         ),
//                         8.ph,
//                         ImageBox(
//                           text: 'Click to Upload Front Side of Card',
//                           onTap: () {
//                             source.captureImageLicenseFront(context);
//                           },
//                           pickedFile: source.loadedImageLicenseFront,
//                         ),
//                         10.ph,
//
//                         10.ph,
//                         CustomText(
//                           "Select Bank",
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//                           ),
//                         ),
//                         8.ph,
//                         DropdownButtonFormField<String>(
//                           value: selectedBank.value,
//                           decoration: InputDecoration(
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(AppSize.border),
//                             ),
//                           ),
//                           hint: const Text('Select Bank'),
//                           onChanged: (String? newValue) {
//                             selectedBank.value = newValue;
//                           },
//                           items:
//                               banks.map<DropdownMenuItem<String>>((String value) {
//                             return DropdownMenuItem<String>(
//                               value: value,
//                               child: Text(value),
//                             );
//                           }).toList(),
//                         ),
//                         10.ph,
//                         CustomText(
//                           "Account Number",
//                           alignment: Alignment.topLeft,
//                           textStyle: TextStyle(
//                             fontSize: AppSize.textSize,
//                             fontWeight: FontWeight.w400,
//                             color: AppColors.title.withOpacity(0.5),
//                           ),
//                         ),
//                         10.ph,
//                         CustomTextField(
//                           hint: Strings.account,
//                           keyboardType: TextInputType.phone,
//                           maxLength: 15,
//                           fillColor: AppColors.primaryWhite,
//                           controller: accountNumber,
//                           borderRadius: AppSize.border,
//                           textCapitalization: TextCapitalization.none,
//                           validator: Validator.validateAccountNumber,
//                         ),
//                         8.ph,
//                         PrimaryButton(
//
//                           onTap: () {
//                             if (!source.registrationFormKey.currentState!.validate()) {
//                               AppRouter.pushReplacement( const Dashboard(
//                               //  address: address ?? '',
//                                // latitude: latitude,
//                                // longitude: longitude,
//                               ));
//                             } else {
//
//                               Prompts.popMessenger(
//                                   'Fields must not be empty.');
//                             }
//                           },
//                           text: 'SAVE',
//                         ),
//                         kBottomNavigationBarHeight.ph,
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

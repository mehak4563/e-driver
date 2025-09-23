// ignore_for_file: file_names

import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/services/firebase_service/notification_service.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_formaters.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/registration_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/controller/auth_provider.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SignUpView extends StatefulHookConsumerWidget {
  const SignUpView({super.key});
  @override
  ConsumerState<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends ConsumerState<SignUpView> {
  NotificationServices notificationServices = NotificationServices();
  void signUpInit() async {
    notificationServices.requestNotificationsPermission();
    notificationServices.firebaseInit(context);
    notificationServices.getDeviceToken().then((value) {
      debugPrint('Device Token: $value');
    });
  }

  @override
  void initState() {
    super.initState();
    signUpInit();
  }

  @override
  Widget build(context) {
    var auth = ref.watch(authProvider);
    TextEditingController fullName = useTextEditingController();
    TextEditingController email = useTextEditingController();
    TextEditingController phoneNo = useTextEditingController();
    TextEditingController password = useTextEditingController();
    TextEditingController confirmpassword = useTextEditingController();
    //FirebaseService firebaseService = FirebaseService();
    GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final ValueNotifier<bool> isObscure = ValueNotifier(true);
    final ValueNotifier<bool> isObscureConfirm = ValueNotifier(true);

    return Scaffold(
      // backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Padding(
          padding: AppInsets.only(left: 25, right: 25, top: 30),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                60.ph,
                SvgPicture.asset(
                  AppAssets.eDriver,

                  // color: Colors.white,
                  height: 60.h,
                  width: 60.h,
                ),
                const Text(
                  "Register Your Account",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                  ),
                ),
                20.ph,
                CustomTextField(
                  hint: "First Name",
                  controller: fullName,
                  validator: Validator.validateValue,
                ),
                10.ph,
                CustomTextField(
                  hint: Strings.number,
                  keyboardType: TextInputType.phone,
                  borderColor: AppColors.appColor2,
                  maxLength: 12,
                  fillColor: AppColors.primaryWhite,
                  controller: phoneNo,
                  inputformater: [
                    NoSpaceFormatter(),
                    FilteringTextInputFormatter.digitsOnly,
                    PhoneNumberFormatter(),
                  ],
                  textCapitalization: TextCapitalization.none,
                  validator: Validator.validateMobile92,
                ),
                10.ph,
                CustomTextField(
                  hint: Strings.email,
                  controller: email,
                  textCapitalization: TextCapitalization.none,
                  validator: Validator.validateEmail,
                  removeSpacing: true,
                  keyboardType: TextInputType.emailAddress,
                ),
                10.ph,
                ValueListenableBuilder<bool>(
                  valueListenable: isObscure,
                  builder: (context, value, child) {
                    return CustomTextField(
                      hint: Strings.password,
                      controller: password,
                      obscureText: value,
                      validator: Validator.validatePass,
                      suffixIcon: InkWell(
                        onTap: () {
                          isObscure.value = !value;
                        },
                        child: Icon(
                          value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 24,
                          color: AppColors.textFeildtext,
                        ),
                      ),
                    );
                  },
                ),
                10.ph,
                // CustomTextField(
                //   hint: "Confirm Password",
                //   controller: confirmpassword,
                //   validator: Validator.validatePass,

                // ),
                ValueListenableBuilder<bool>(
                  valueListenable: isObscureConfirm,
                  builder: (context, value, child) {
                    return CustomTextField(
                      hint: 'Confirm Password',
                      controller: confirmpassword,
                      obscureText: value,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value != password.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                      suffixIcon: InkWell(
                        onTap: () {
                          isObscureConfirm.value = !value;
                        },
                        child: Icon(
                          value
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 24,
                          color: AppColors.textFeildtext,
                        ),
                      ),
                    );
                  },
                ),

                20.ph,
                PrimaryButton(
                  loader: auth.hasLoader(ApiRoutes.signUp),
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      auth.signUp(
                        SignUpEntity(
                          name: fullName.text,
                          email: email.text,
                          password: password.text,
                          passwordConfirmation: confirmpassword.text,
                          phone: phoneNo.text,
                          role: 'user',
                        ),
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
    );
  }
}

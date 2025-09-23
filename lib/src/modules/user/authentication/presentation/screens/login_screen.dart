import 'package:edriver_updated/src/components/reusalble_loader.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/theme/app_textstyles.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_enums.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/driver/authentication/presentation/screens/Registration/phone_no.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/forgot_password_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/sign_in_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/controller/auth_provider.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/screens/sign_up.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../components/custom_text.dart';
import '../../../../../components/custom_textfield.dart';
import '../../../../../components/primary_button.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final TextEditingController resetEmailController = TextEditingController();
  final ValueNotifier<bool> isObscure = ValueNotifier(true);
  final GlobalKey<FormState> forgetPasswordFormKey = GlobalKey<FormState>();
  UserType selectedUserType = UserType.user;

  // final FirebaseService firebaseService = FirebaseService();

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    resetEmailController.dispose();
    isObscure.dispose();
    super.dispose();
  }
  void _showModalBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(41)),
    ),
    builder: (BuildContext context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: FractionallySizedBox(
          heightFactor: 0.5,
          child: HookConsumer(
            builder: (context, ref, _) {
              final isLoading = ref.watch(modalLoadingProvider);
              final auth = ref.watch(authProvider);

              return Form(
                key: forgetPasswordFormKey,
                child: Container(
                  padding: AppInsets.all(all: 16.0),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            10.pw,
                            CustomText(
                              "Forgot Password",
                              alignment: Alignment.center,
                              textStyle: AppTextStyles.middleBlackBoldTextStyle,
                            ),
                            IconButton(
                              icon: const Icon(CupertinoIcons.multiply),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                        10.ph,
                        CustomTextField(
                          hint: Strings.email,
                          controller: resetEmailController,
                          textCapitalization: TextCapitalization.none,
                          validator: Validator.validateEmail,
                        ),
                        20.ph,
                        PrimaryButton(
                          loader: isLoading,
                          onTap: () async {
                            if (forgetPasswordFormKey.currentState!.validate()) {
                              ref.read(modalLoadingProvider.notifier).setLoading(true);
                              await auth.forgotPassword(
                                ForgotPasswordEntity(email: resetEmailController.text),
                              );
                              ref.read(modalLoadingProvider.notifier).setLoading(false);
                            }
                          },
                          text: "Request",
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
    },
  );
}


  @override
  Widget build(BuildContext context) {
    // final authCon = ref.watch(authController);
    final auth = ref.watch(authProvider);

    return Scaffold(
      body: Center(
        child: Padding(
          padding: AppInsets.symmetric(horizontal: 16.w),
          child: SafeArea(
            bottom: false,
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  60.ph,
                  SvgPicture.asset(AppAssets.eDriver, height: 60.h),
                  30.ph,
                  CustomText(
                    "Login",
                    textStyle: TextStyle(
                      fontSize: AppSize.headSize * 1.125,
                      fontWeight: FontWeight.bold,
                      color: AppColors.title,
                    ),
                  ),
                  CustomText(
                    "To continue, first verify that it's you",
                    textStyle: TextStyle(
                      fontSize: AppSize.middleSize,
                      fontWeight: FontWeight.w400,
                      color: AppColors.title.withOpacity(0.5),
                    ),
                  ),
                  30.ph,
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<UserType>(
                          title: const Text('User'),
                          value: UserType.user,
                          groupValue: selectedUserType,
                          onChanged: (UserType? value) {
                            setState(() {
                              selectedUserType = value!;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<UserType>(
                          title: const Text('Driver'),
                          value: UserType.driver,
                          groupValue: selectedUserType,
                          onChanged: (UserType? value) {
                            setState(() {
                              selectedUserType = value!;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  CustomTextField(
                    hint: Strings.emailAddress,
                    controller: emailController,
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
                        controller: passController,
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
                  8.ph,
                  GestureDetector(
                    onTap: () => _showModalBottomSheet(context),
                    child: CustomText(
                      "Forgot Password?",
                      alignment: Alignment.bottomRight,
                      textStyle: TextStyle(
                        fontSize: AppSize.middleSize / 1.2,
                        color: AppColors.title.withOpacity(0.5),
                      ),
                    ),
                  ),
                  20.ph,
                  PrimaryButton(
                    loader: auth.hasLoader(ApiRoutes.signIn),
                    text: 'Sign In',
                    onTap: () async {
                      if (_formKey.currentState!.validate()) {
                        auth.logIn(
                          SignInEntity(
                            email: emailController.text,
                            password: passController.text,
                            // role: selectedUserType == UserType.user
                            //     ? 'user'
                            //     : 'driver',
                          ),
                        );
                        // try {
                        //   authCon.userModel =
                        //       await firebaseService.loginWithEmail(
                        //     emailController.text,
                        //     passController.text,
                        //   );

                        //   // ignore: use_build_context_synchronously
                        //   ScaffoldMessenger.of(context)
                        //       .showSnackBar(
                        //         const SnackBar(
                        //           content: Text('Account login successfully!'),
                        //           duration: Duration(seconds: 1),
                        //           behavior: SnackBarBehavior.floating,
                        //           backgroundColor: AppColors.appColor2,
                        //         ),
                        //       )
                        //       .closed
                        //       .then((_) {
                        //     if (auth.signInData != null) {
                        //       _handleLoginSuccess(auth.signInData!);
                        //     }
                        //   });
                        // } catch (e) {
                        //   authCon.changeLoading(false);
                        //   // ignore: use_build_context_synchronously
                        //   ScaffoldMessenger.of(context).showSnackBar(
                        //     const SnackBar(
                        //       content: Text('Something Went Wrong!'),
                        //       duration: Duration(seconds: 1),
                        //       behavior: SnackBarBehavior.floating,
                        //       backgroundColor: AppColors.pizzaYellow,
                        //     ),
                        //   );
                        // }
                      }
                    },
                  ),
                  140.ph,
                  //  const Spacer(),
                  TextButton(
                    onPressed: () {
                      if (selectedUserType == UserType.user) {
                        AppRouter.push(const SignUpView());
                      } else {
                        AppRouter.push(const PhoneNumberScreen());
                      }
                    },
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        text: selectedUserType == UserType.user
                            ? "Don't have an account? "
                            : "I am a driver... ",
                        style: TextStyle(
                          fontSize: AppSize.middleSize / 1.2,
                          color: AppColors.textFeildtext,
                        ),
                        children: [
                          TextSpan(
                            text: selectedUserType == UserType.user
                                ? "Sign Up"
                                : "Register As Driver",
                            style: TextStyle(
                              fontSize: AppSize.middleSize / 1.2,
                              color: AppColors.appColor3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: kBottomNavigationBarHeight),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

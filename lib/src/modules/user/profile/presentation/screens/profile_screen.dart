import 'package:edriver_updated/src/components/custom_text.dart';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/entities/update_profile_entity.dart';
import 'package:edriver_updated/src/modules/user/profile/presentation/provider/profile_provider.dart';
import 'package:edriver_updated/src/modules/user/profile/presentation/widgets/user_profile_header.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ProfileScreen extends StatefulHookConsumerWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(userProfileProvider).getProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final source = ref.watch(userProfileProvider);

    final nameController = useTextEditingController();
    final phoneController = useTextEditingController();
    // final emailController = useTextEditingController();
    final updateProfileFormKey = GlobalKey<FormState>();

    useEffect(() {
      nameController.text = source.getProfileData?.data?.name ??
          (AuthHandler.ref.user?.name ?? "");
      phoneController.text = source.getProfileData?.data?.phone ??
          (AuthHandler.ref.user?.phone ?? "");
      // emailController.text = source.getProfileData?.data?.email ??
      //     (AuthHandler.ref.user?.email ?? "");
      return null;
    }, []);

    return Scaffold(
      body: SingleChildScrollView(
        child: Form(
          key: updateProfileFormKey,
          child: Column(
            children: [
              ProfileAppbar(
                profileImage: source.getProfileData?.data?.image,
              ),
              Padding(
                padding: AppInsets.only(left: 16.0, right: 16, bottom: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    15.ph,
                    CustomText(
                      "Your Name",
                      alignment: Alignment.centerLeft,
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primaryBlack,
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                              ),
                    ),
                    20.ph,
                    CustomTextField(
                      textCapitalization: TextCapitalization.words,
                      hint: 'Entre Your Name',
                      controller: nameController,
                      validator: Validator.validateValue,
                    ),
                    25.ph,
                    CustomText(
                      "Phone number",
                      alignment: Alignment.centerLeft,
                      textStyle:
                          Theme.of(context).textTheme.labelSmall?.copyWith(
                                color: AppColors.primaryBlack,
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                              ),
                    ),
                    20.ph,
                    CustomTextField(
                      keyboardType: TextInputType.phone,
                      maxLength: 13,
                      hint: 'Entre Phone Number',
                      //    validator: AppValidator.validateIndianPhoneNumber,
                      controller: phoneController,
                    ),
                    25.ph,
                    // CustomText(
                    //   "Email",
                    //   alignment: Alignment.centerLeft,
                    //   textStyle:
                    //       Theme.of(context).textTheme.labelSmall?.copyWith(
                    //             color: AppColors.primaryBlack,
                    //             fontWeight: FontWeight.w600,
                    //             fontSize: 16.sp,
                    //           ),
                    // ),
                    20.ph,
                    // CustomTextField(
                    //   removeSpacing: true,
                    //   hint: 'Your email here',
                    //   controller: emailController,
                    //   validator: Validator.validateEmail,
                    // ),
                  ],
                ),
              ),
              Padding(
                padding: AppInsets.symmetric(horizontal: 16),
                child: PrimaryButton(
                  loader: source.hasLoader(ApiRoutes.updateUserProfile),
                  onTap: () async {
                    if (updateProfileFormKey.currentState!.validate() &&
                        source.image != null) {
                      await source.updateProfile(
                        entity: UpdateProfileEntity(
                          name: nameController.text,
                          phone: phoneController.text,
                        ),
                        imagePath: source.imagePath.isEmpty
                            ? source.getProfileData?.data?.image.toString() ??
                                ''
                            : source.imagePath,
                      );
                      FocusNode().unfocus();
                    }
                  },
                  text: 'Update Profile',
                ),
              ),
              12.ph,
            ],
          ),
        ),
      ),
    );
  }
}

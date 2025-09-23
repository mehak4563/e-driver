import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/post_confrimation_registration_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../../components/bottom_rounded_header.dart';
import '../../../../../../components/primary_button.dart';
import '../../../../../../components/selectable_tile.dart';
import '../../controller/registration_provider.dart';
import 'bank_details.dart';
import 'nic_screen.dart';
import 'basic_info.dart';
import 'license.dart';

class RegisterHome extends StatefulHookConsumerWidget {
  final String phoneNo;
  final String userType;

  const RegisterHome({
    super.key,
    this.userType = 'driver',
    required this.phoneNo,
  });

  @override
  ConsumerState<RegisterHome> createState() => _RegisterHomeState();
}

class _RegisterHomeState extends ConsumerState<RegisterHome> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(driverRegistrationProvider)
          .getRegistration(phoneNumber: widget.phoneNo);
    });
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> homeFormKey = GlobalKey<FormState>();
    final auth = ref.watch(driverRegistrationProvider);

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ScreenHeader(showLogo: false, value: 'Registration'),
            Padding(
              padding: AppInsets.symmetric(horizontal: 24.sp),
              child: Form(
                key: homeFormKey,
                child: Consumer(
                  builder: (_, ref, child) {
                    final register = ref.watch(driverRegistrationProvider);
                    register.clearInstructorDetails();

                    final options = widget.userType == 'driver'
                        ? register.options
                        : register.options
                            .where((option) =>
                                option.title != 'License' &&
                                option.title != 'NIC')
                            .toList();

                    final completed = register.getRegistartionData?.data;

                    return Column(
                      children: [
                        30.ph,
                        ListView.separated(
                          itemCount: options.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: EdgeInsets.zero,
                          itemBuilder: (_, i) {
                            bool isDisabled = false;

                            if (widget.userType == 'driver') {
                              if (i == 0) {
                                isDisabled =
                                    completed?.basicInformation ?? false;
                              }
                              if (i == 1) isDisabled = completed?.cnic ?? false;
                              if (i == 2) {
                                isDisabled = completed?.license ?? false;
                              }
                              if (i == 3) {
                                isDisabled = completed?.bankDetail ?? false;
                              }
                            } else {
                              if (i == 0) {
                                isDisabled =
                                    completed?.basicInformation ?? false;
                              }
                              if (i == 1) {
                                isDisabled = completed?.bankDetail ?? false;
                              }
                            }

                            return SelectableTile(
                              title: options[i].title,
                              selected: options[i].selected,
                              isGray: isDisabled,
                              onTap: isDisabled
                                  ? null
                                  : () {
                                      if (i == 0) {
                                        AppRouter.push(BasicInfoScreen(
                                            phoneNo: widget.phoneNo));
                                      }
                                      if (i == 1 &&
                                          widget.userType == 'driver') {
                                        AppRouter.push(NicCardScreen(
                                            phoneNo: widget.phoneNo));
                                      }
                                      if (i == 2 &&
                                          widget.userType == 'driver') {
                                        AppRouter.push(LicenseScreen(
                                            phoneNo: widget.phoneNo));
                                      }
                                      if ((i == 1 &&
                                              widget.userType == 'user') ||
                                          (i == 3 &&
                                              widget.userType == 'driver')) {
                                        AppRouter.push(BankDetailsScreen(
                                            phoneNumber: widget.phoneNo));
                                      }
                                    },
                              suffix: isDisabled
                                  ? const Icon(Icons.lock,
                                      color: AppColors.primaryWhite)
                                  : null,
                            );
                          },
                          separatorBuilder: (_, i) => 8.ph,
                        ),
                        20.ph,
                        // PrimaryButton(
                        //   onTap: () {
                        //     if (homeFormKey.currentState?.validate() ?? false) {
                        //       if (widget.userType == 'driver') {
                        //         AppRouter.pushReplacement(const BottomNavBar());
                        //       } else {
                        //         AppRouter.pushReplacement(const HomePage());
                        //       }
                        //     } else {
                        //       Prompts.popMessenger('Fields must not be empty.');
                        //     }
                        //   },
                        //   text: 'SAVE',
                        // ),

                        PrimaryButton(
                          loader:
                              auth.hasLoader(ApiRoutes.postConfirmRegistration),
                          onTap: () {
                            if (homeFormKey.currentState!.validate()) {
                              auth.postConfrimRegistration(
                                PostConfirmRegistrationEntity(
                                    phone: widget.phoneNo, status: 1),
                              );
                              FocusNode().unfocus();
                            }
                          },
                          text: 'Sign Up',
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

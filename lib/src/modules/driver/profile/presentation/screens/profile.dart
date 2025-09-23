import 'package:carousel_slider/carousel_slider.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/widget/performance_chart.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/widget/rate_performance.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/widget/weekly_chart.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/provider/profile_provider.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/screens/update_bank_detail.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/screens/update_cnic.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/screens/update_license.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/screens/update_profile_screen.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/widgets/profile_card.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/widgets/profile_picture.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class DriverProfileScreen extends HookConsumerWidget {
  const DriverProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Theme.of(context);
    final profileProviderNotifier = ref.read(profileProvider.notifier);
    final profileState = ref.watch(profileProvider);

    useEffect(() {
      Future.microtask(() {
        profileProviderNotifier.getProfile();
      });
      return null;
    }, []);
    final GlobalKey<FormState> driverProfileFoamkey = GlobalKey<FormState>();

    if (profileState.profileData == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Driver Profile'),
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              AppRouter.push(const UpdateProfileScreen());
            },
          ),
        ],
      ),
      body: Column(
        children: [
          ProfilePicture(
              profileImage:
                  profileState.profileData?.data?.profile?.profilePicture),
          Expanded(
            child: SingleChildScrollView(
              padding: AppInsets.all(all: 16),
              child: Form(
                key: driverProfileFoamkey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    20.ph,
                    CarouselSlider(
                      items: const [
                        WeeklyChart(),
                        PerformanceChart(),
                        RatePerformance(),
                      ],
                      options: CarouselOptions(
                        height: 290.h,
                        autoPlay: false,
                        enlargeCenterPage: true,
                      ),
                    ),
                    //  16.ph,
                    const _SectionTitle(title: 'Performance'),
                    Row(
                      //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InfoCardProfile(
                            showArrowDropDown: false,
                            color: AppColors.perMonth,
                            title: 'Rides',
                            value: profileState
                                    .profileData?.data?.performance?.totalRides
                                    .toString() ??
                                '?',
                            icon: Icons.directions_car),
                        10.pw,
                        InfoCardProfile(
                            showArrowDropDown: false,
                            color: AppColors.secondaryYellow,
                            title: 'Rating',
                            value: profileState
                                    .profileData?.data?.performance?.totalRides
                                    .toString() ??
                                '?',
                            icon: Icons.star),
                      ],
                    ),
                    10.ph,
                    Row(children: [
                      const InfoCardProfile(
                          showArrowDropDown: false,
                          color: AppColors.purpleBg,
                          title: 'Comp.',
                          value: '98%',
                          icon: Icons.check_circle),
                      10.pw,
                      const InfoCardProfile(
                          showArrowDropDown: false,
                          color: AppColors.hourly,
                          title: 'Earn',
                          value: 'Pkr 500',
                          icon: Icons.money),
                    ]),
                    10.ph,
                    const _SectionTitle(title: 'Identification'),
                    Row(
                      // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        InfoCardProfile(
                          icon: Icons.perm_identity,
                          color: AppColors.peachBg,
                          title: 'License',
                          onTap: () {
                            AppRouter.push(const UpdateLicense());
                          },
                        ),
                        10.pw,
                        InfoCardProfile(
                          color: AppColors.perDay,
                          icon: Icons.credit_card,
                          title: 'NIC',
                          onTap: () {
                            AppRouter.push(const UpdateCnicScreen());
                          },
                        ),
                      ],
                    ),
                    10.ph,
                    InfoCardProfile(
                      color: AppColors.pinkBg,
                      icon: Icons.account_balance,
                      title: 'Bank',
                      onTap: () {
                        AppRouter.push(const UpdateBankDetailsScreen());
                      },
                    ),
                    10.ph,
                    PrimaryButton(
                      onTap: () {
                        AuthHandler.ref.logout();
                      },
                      text: 'Logout',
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

class _SectionTitle extends HookConsumerWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final profileState = ref.watch(profileProvider);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

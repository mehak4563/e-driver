import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/screens/change_password_screen.dart';
import 'package:edriver_updated/src/modules/user/booking/presentation/screens/booking_opt.dart';
import 'package:edriver_updated/src/modules/user/map/presentation/screens/save_address.dart';
import 'package:edriver_updated/src/modules/user/map/presentation/widget/address_selection_bottomsheet.dart';
import 'package:edriver_updated/src/modules/user/my_rides/presentation/screens/my_ride.dart';
import 'package:edriver_updated/src/modules/user/profile/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../components/custom_text.dart';
import '../../../../../components/custom_textfield.dart';
import '../../../../../components/dialogue_box.dart';
import '../../../../../components/info_card.dart';
import '../../../booking/presentation/controller/booking_provider.dart';
import '../../../booking/presentation/screens/ride_confirmation.dart';
import '../controller/home_provider.dart';

// class HomePage extends ConsumerWidget {
//   final String? address;
//   final double? latitude;
//   final double? longitude;

//   const HomePage({super.key, this.address, this.latitude, this.longitude});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final homePageNotifier = ref.watch(homePageProvider);
//     final bookingNotifier = ref.read(bookingProvider.notifier);

class HomePage extends ConsumerStatefulWidget {
  final String? address;
  final double? latitude;
  final double? longitude;

  const HomePage({super.key, this.address, this.latitude, this.longitude});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(bookingProvider.notifier).fetchPackages());
  }

  @override
  Widget build(BuildContext context) {
    final homePageNotifier = ref.watch(homePageProvider);
    final bookingNotifier = ref.watch(bookingProvider);
    var bannerHeight = 274.25;
    var cardHeight = 274.25 - 228;

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        final shouldExit = await showCustomExitDialog(context);
        return shouldExit ?? false;
      },
      child: Scaffold(
        drawer: _buildDrawer(context, ref),
        body: Stack(
          children: [
            Column(
              children: [
                AnimatedSwitcher(
                  duration: const Duration(seconds: 1),
                  child: homePageNotifier.state.showFirstImage
                      ? Container(
                          key: const ValueKey(1),
                          height: bannerHeight,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(AppAssets.morning),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.topLeft,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(top: 50, left: 16),
                                  child: Builder(
                                    builder: (contextR) => IconButton(
                                      icon: const Icon(Icons.menu, size: 30),
                                      color: Colors.white,
                                      onPressed: () {
                                        Scaffold.of(contextR).openDrawer();
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              Center(
                                child: Text(
                                  "Good Morning",
                                  style: TextStyle(
                                    fontSize: AppSize.middleSize,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primaryBlack,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 10.0,
                                        color: Colors.black.withOpacity(0.5),
                                        offset: const Offset(2.0, 2.0),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      : Container(
                          key: const ValueKey(2),
                          height: bannerHeight,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(AppAssets.night),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Stack(
                            children: [
                              Align(
                                alignment: Alignment.topLeft,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(top: 50, left: 16),
                                  child: Builder(
                                    builder: (contextR) => IconButton(
                                      icon: const Icon(Icons.menu, size: 30),
                                      color: Colors.white,
                                      onPressed: () {
                                        Scaffold.of(contextR).openDrawer();
                                      },
                                    ),
                                  ),
                                ),
                              ),
                              Center(
                                child: Text(
                                  "Good Night",
                                  style: TextStyle(
                                    fontSize: AppSize.middleSize,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        blurRadius: 10.0,
                                        color: Colors.black.withOpacity(0.5),
                                        offset: const Offset(2.0, 2.0),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                      top: bannerHeight / 1.75 - cardHeight + 90,
                      left: 16,
                      right: 16,
                      bottom: 100,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              "Plan My Trip",
                              alignment: Alignment.centerLeft,
                              textStyle: TextStyle(
                                fontSize: AppSize.middleSize,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primaryBlack,
                              ),
                            ),
                          ],
                        ),
                        // GridView.builder(
                        //   shrinkWrap: true,
                        //   physics: const NeverScrollableScrollPhysics(),
                        //   gridDelegate:
                        //       const SliverGridDelegateWithFixedCrossAxisCount(
                        //     crossAxisCount: 2,
                        //     mainAxisSpacing: 16.0,
                        //     crossAxisSpacing: 16.0,
                        //     childAspectRatio: 1.2,
                        //   ),
                        //   itemCount: bookingNotifier.infoCardDataList.length,
                        //   itemBuilder: (context, index) {
                        //     final data =
                        //         bookingNotifier.infoCardDataList[index];
                        //     return InfoCard(
                        //       color: data.color,
                        //       title: data.title,
                        //       image: data.image,
                        //       value: data.value,
                        //       onTap: () {
                        //         bookingNotifier.setSelectedCard(data);
                        //         bookingNotifier
                        //             .setOption(data.bookingOption.displayName);
                        //         AppRouter.push(
                        //           BookingScreen(
                        //             address: address ?? '',
                        //             initialLatitude: latitude,
                        //             initialLongitude: longitude,
                        //           ),
                        //         );
                        //       },
                        //     );
                        //   },
                        // ),
                        if (bookingNotifier.infoCardDataList.isEmpty)
                          Skeletonizer(
                            enabled: true,
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 16.0,
                                crossAxisSpacing: 16.0,
                                childAspectRatio: 1.2,
                              ),
                              itemCount: 4, // Number of shimmer cards
                              itemBuilder: (context, index) {
                                return Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 20,
                                          width: double.infinity,
                                          color: Colors.grey,
                                        ),
                                        10.ph,
                                        Container(
                                          height: 14,
                                          width: 100,
                                          color: Colors.grey,
                                        ),
                                        6.ph,
                                        Container(
                                          height: 14,
                                          width: 60,
                                          color: Colors.grey,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                        else
                          GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: 16.0,
                                crossAxisSpacing: 16.0,
                                childAspectRatio: 1.2,
                              ),
                              itemCount:
                                  bookingNotifier.infoCardDataList.length,
                              itemBuilder: (context, index) {
                                final data =
                                    bookingNotifier.infoCardDataList[index];
                                return InfoCard(
                                    color: data.color,
                                    title: data.title,
                                    image: data.image,
                                    value: data.value,
                                    onTap: () {
                                      bookingNotifier.setSelectedCard(data);
                                      bookingNotifier.setOption(
                                          data.bookingOption.displayName);
                                      AppRouter.push(BookingScreen(
                                        address: widget.address ?? '',
                                        initialLatitude: widget.latitude,
                                        initialLongitude: widget.longitude,
                                        packageId: bookingNotifier
                                                .packageData?.data![index].id ??
                                            0,
                                      ));
                                    });
                              }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              top: bannerHeight / 1.75,
              left: 16,
              right: 16,
              child: Container(
                padding: AppInsets.all(all: 16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Image.asset(
                            AppAssets.car,
                            height: 140,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                        10.pw,
                      ],
                    ),
                    20.ph,
                    CustomText(
                      "Hire a Professional Car Driver",
                      alignment: Alignment.center,
                      textStyle: TextStyle(
                        fontSize: AppSize.middleSize,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryBlack,
                      ),
                    ),
                    10.ph,
                    GestureDetector(
                      onTap: () async {
                        final result =
                            await showModalBottomSheet<Map<String, dynamic>>(
                          context: context,
                          isScrollControlled: true,
                          builder: (context) => const SizedBox(
                              height: 500,
                              child: AddressSelectionBottomSheet()),
                        );
                        if (result != null) {
                          ref.read(bookingProvider).setAddress(
                                result['address'] as String? ?? '',
                                lat: result['latitude'] as double?,
                                lng: result['longitude'] as double?,
                                locationId: result['locationId'] as int?,
                              );
                        }
                      },
                      child: AbsorbPointer(
                        child: CustomTextField(
                          suffixIcon: const Icon(
                            Icons.edit,
                            color: AppColors.logoColor,
                          ),
                          enabled: false,
                          hint: widget.address ?? 'Your Location',
                          borderColor: AppColors.logoColor,
                          textCapitalization: TextCapitalization.none,
                          prefixIcon: const Icon(
                            Icons.location_on,
                            color: AppColors.logoColor,
                          ),
                        ),
                      ),
                    ),
                    10.ph,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context, WidgetRef ref) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: AppColors.logoColor, // Use your app's primary color
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  'Menu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                10.ph,
                Text(
                  'Welcome User', // You can replace with actual user name
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.history),
            title: const Text('My Rides'),
            onTap: () {
              AppRouter.push(const MyRides());
            },
          ),
          ListTile(
            leading: const Icon(Icons.person_2_outlined),
            title: const Text('Profile'),
            onTap: () {
              // Navigate to payment methods
              AppRouter.push(const ProfileScreen());
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Saved Addresses'),
            onTap: () {
              AppRouter.push(
                const SavedAddressesScreen(isSelectingForBooking: false),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.help),
            title: const Text('Change Password'),
            onTap: () {
              AppRouter.push(
                const ChangePasswordScreen(),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              AuthHandler.ref.logout();
            },
          ),
        ],
      ),
    );
  }
}

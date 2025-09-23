import 'package:edriver_updated/src/core/theme/app_colors.dart';

import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/provider/dashboard_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class BottomNavBar extends ConsumerWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboard = ref.watch(bottomNavBarProvider);
    return Scaffold(
      bottomNavigationBar: Material(
        elevation: 8,
        shadowColor: AppColors.casper,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.r),
            topRight: Radius.circular(30.r),
          ),
          child: BottomNavigationBar(
            elevation: 2,
            currentIndex: dashboard.selectedIndex,
            onTap: (index) {
              dashboard.onItemTapped(index);
            },
            selectedItemColor: AppColors.appColor2,
            unselectedItemColor: AppColors.casper,
            type: BottomNavigationBarType.fixed,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            selectedLabelStyle:
                GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 11),
            unselectedLabelStyle:
                GoogleFonts.poppins(fontWeight: FontWeight.w400, fontSize: 11),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.home, color: AppColors.casper),
                activeIcon:
                    Icon(CupertinoIcons.home, color: AppColors.appColor2),
                label: "Home",
              ),
              // BottomNavigationBarItem(
              //      icon: Icon(CupertinoIcons.settings, color: AppColors.casper),
              //       activeIcon: Icon(CupertinoIcons.settings, color: AppColors.saffron),
              //       label: "Setting",
              //     ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.add, color: AppColors.casper),
                activeIcon:
                    Icon(CupertinoIcons.add, color: AppColors.appColor2),
                label: "Rides",
              ),
              BottomNavigationBarItem(
                icon: Icon(CupertinoIcons.person, color: AppColors.casper),
                activeIcon:
                    Icon(CupertinoIcons.person, color: AppColors.appColor2),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
      body: dashboard.dashboardScreens[dashboard.selectedIndex],
    );
  }
}

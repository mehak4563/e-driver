
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/core/utils/app_size.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/entity/request_entity.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/provider/dashboard_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../components/custom_text.dart';
import '../../../../../components/dialogue_box.dart';
import '../../../job_request/presentation/screens/request.dart';
import '../../../job_request/presentation/widget/job_request_card.dart';

class Dashboard extends ConsumerWidget {
  const Dashboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final jobNotifier = ref.watch(bottomNavBarProvider);

    // ignore: deprecated_member_use
    return WillPopScope(
      onWillPop: () async {
        final shouldExit = await showCustomExitDialog(context);
        return shouldExit ?? false;
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: const Text('Dashboard'),
        ),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: AppInsets.only(left: 16, right: 16),
                child: RefreshIndicator(
                  onRefresh: () async {
                    await Future.delayed(const Duration(seconds: 1));
                    ref.read(bottomNavBarProvider).addJob(
                          JobRequest(
                            price: 'Rs. 1800',
                            pickupLocation:
                                ' W38R+3CH,75300, Gulshan-e-Iqbal, Karachi, Sindh, Pakistan',
                            dropOffLocation:
                                ' W49V+W82 Gulistan-e-Johar, Karachi, Pakistan}',
                            message: 'Urgent delivery!',
                          ),
                        );
                  },
                  child: ListView(
                    children: [
                      20.ph,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            "Job Request",
                            alignment: Alignment.topLeft,
                            textStyle: TextStyle(
                              fontSize: AppSize.headSize,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryBlack,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              AppRouter.push(const JobRequestScreen());
                            },
                            child: const CustomText(
                              "View All",
                              textStyle: TextStyle(
                                color: AppColors.appColor3,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      ...jobNotifier.jobRequests.map(
                        (job) => JobRequestCard(
                          price: job.price,
                          pickupLocation: job.pickupLocation,
                          dropOffLocation: job.dropOffLocation,
                          message: job.message,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';

import 'package:flutter/material.dart';
import '../../../../../components/info_card.dart';

class InfoCardSection extends StatelessWidget {
  const InfoCardSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children:  [
        InfoCard(
                            color: AppColors.perMonth,
                            title: "Total income",
                            value: "21",
                            unit: "units",
                            image: AppAssets.income,
                          ),
                          10.pw,
                          InfoCard(
                            color: AppColors.secondaryCoral,
                            title: "Total Rides",
                            value: "9",
                            unit: "units",
                            image: AppAssets.totalRides,

                          ),
      ],
    );
  }
}

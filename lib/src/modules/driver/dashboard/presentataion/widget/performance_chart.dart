import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../components/custom_text.dart';


class PerformanceChart extends StatelessWidget {
  const PerformanceChart({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomText(
          "Performance Chart",
          textStyle: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: AppColors.title,
          ),
        ),
        20.ph,
        SizedBox(
          height: 200.h,
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: true),
              borderData: FlBorderData(
                show: true,
                border: Border.all(color: AppColors.borderGrey),
              ),
              minX: 0,
              maxX: 6,
              minY: 0,
              maxY: 10,
              lineBarsData: [
                LineChartBarData(
                  spots: [
                    const FlSpot(0, 3),
                    const FlSpot(1, 4),
                    const FlSpot(2, 6),
                    const FlSpot(3, 8),
                    const FlSpot(4, 5),
                    const FlSpot(5, 9),
                  ],
                  isCurved: true,
                  color: AppColors.appColor2,
                  barWidth: 4,
                  belowBarData: BarAreaData(show: false),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

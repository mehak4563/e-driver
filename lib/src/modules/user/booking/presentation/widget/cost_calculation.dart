import 'package:edriver_updated/src/components/custom_containor.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/modules/user/booking/presentation/controller/booking_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CostCalculation extends ConsumerStatefulWidget {
  const CostCalculation({super.key});

  @override
  ConsumerState<CostCalculation> createState() => _CostCalculationState();
}

class _CostCalculationState extends ConsumerState<CostCalculation> {
  @override
  void initState() {
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   ref.read(bookingProvider).getSinglePackage(
    //       ref.read(bookingProvider).getSinglePackagesData?.data?.id ?? 0);
    // });
  }

  @override
  Widget build(BuildContext context) {
    final bookingNotifier = ref.watch(bookingProvider);

    final selectedValue = bookingNotifier.selectedValue ?? 0;
    final packageData = bookingNotifier.getSinglePackagesData?.data;
    final rate = packageData?.rate ?? '0';
    final timeUnit = bookingNotifier.getTimeUnitForPackage();

    return CustomContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Cost Calculation',
              style: TextStyle(fontWeight: FontWeight.bold)),
          6.ph,
          if (selectedValue > 0) ...[
            _buildCostRow('Rate per $timeUnit', rate),
            _buildCostRow('Number of ${timeUnit}s', selectedValue.toString()),
            4.ph,
          ],
          _buildCostRow('Base Cost',
              '${bookingNotifier.calculateTotalCostWithoutPlatformFee()}'),
          4.ph,
          _buildCostRow('Platform fees', '${bookingNotifier.platformFee}'),
          const Divider(),
          if (selectedValue > 0)
            _buildCostRow(
                'Base Cost', '${bookingNotifier.calculateTotalCost()}'),
        ],
      ),
    );
  }

  Widget _buildCostRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title,
            style: TextStyle(fontSize: 12, color: AppColors.primaryDGrey)),
        Text(value,
            style: TextStyle(fontSize: 12, color: AppColors.primaryDGrey)),
      ],
    );
  }
}

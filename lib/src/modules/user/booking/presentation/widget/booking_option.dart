import 'package:edriver_updated/src/components/custom_containor.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/modules/user/booking/presentation/controller/booking_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BookingOptionContainer extends ConsumerWidget {
  const BookingOptionContainer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingNotifier = ref.watch(bookingProvider);
    final bookingNotifierRead = ref.read(bookingProvider.notifier);
    final selectedOption = bookingNotifier.getTimeUnitForPackage();
    final selectedValue = bookingNotifier.selectedValue ?? 0;

    final showDiscountMessage = selectedOption.toLowerCase().contains('hour') &&
        selectedValue <= 4 &&
        selectedValue > 0;

    return CustomContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Select Booking Option',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 10),

          // Booking Option Type
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                selectedOption,
                style:
                    TextStyle(fontSize: 18.sp, color: AppColors.primaryDGrey),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Value Picker
          GestureDetector(
            onTap: () =>
                _showValuePopup(context, bookingNotifier, bookingNotifierRead),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.primaryWhite,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.black),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedValue > 0
                        ? '$selectedValue $selectedOption'
                        : 'Select Value',
                    style:
                        TextStyle(fontSize: 12, color: AppColors.primaryDGrey),
                  ),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),

          // ✅ Discount Message
          if (showDiscountMessage) ...[
            const SizedBox(height: 8),
            const Text(
              '🎉 Get 20% off on hiring for more than 4 hours!',
              style: TextStyle(
                color: AppColors.appColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showValuePopup(
    BuildContext context,
    BookingNotifier bookingNotifier,
    BookingNotifier bookingNotifierRead,
  ) {
    final selectedOption = bookingNotifier.getTimeUnitForPackage();
    final timeOptions = bookingNotifier.getTimeOptionsForPackage();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Select $selectedOption'),
          content: SizedBox(
            width: double.minPositive,
            height: 200,
            child: Scrollbar(
              thumbVisibility: true,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: timeOptions.length,
                itemBuilder: (context, index) {
                  final value = timeOptions[index];
                  final unitLabel =
                      bookingNotifier.getFormattedUnit(value, selectedOption);

                  return ListTile(
                    title: Text('$value $unitLabel'),
                    onTap: () {
                      Navigator.pop(context);
                      bookingNotifierRead.setValue(value);
                      // ❌ Removed SnackBar
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

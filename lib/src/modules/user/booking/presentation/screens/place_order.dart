
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/modules/user/booking/presentation/widget/payment_method_tile.dart';
import 'package:flutter/material.dart';

import '../../../../../components/primary_button.dart';

class PaymentScreen extends StatelessWidget {

  const PaymentScreen({super.key});

  void _showOrderPlacedDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          title: const Icon(
            Icons.check_circle,
            color: Colors.green,
            size: 60,
          ),
          content: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Confirm user',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Your user has been there very soon',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),

            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            20.ph,
            // Payment Methods
            PaymentMethodTile(
              title: 'Cash on delivery',
              icon: Icons.money,
              selected: true,
              onTap: () {
              },
            ),
            const Spacer(),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Subtotal'),
                Text('₹487.00'),
              ],
            ),
            const SizedBox(height: 8.0),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Taxes'),
                Text('₹22.50'),
              ],
            ),
            const Divider(),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('₹509.50', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red)),
              ],
            ),
            const SizedBox(height: 16.0),
            SizedBox(
              width: double.infinity,
              child: PrimaryButton(
                textColor: AppColors.primaryWhite,
                text: 'Confirm user ',
                onTap: () {
                  _showOrderPlacedDialog(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

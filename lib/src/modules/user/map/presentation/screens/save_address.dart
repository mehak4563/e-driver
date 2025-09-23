import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/components/delete_dialoge_box.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/modules/user/booking/presentation/controller/booking_provider.dart';
import 'package:edriver_updated/src/modules/user/map/presentation/controller/address_provider.dart';
import 'package:edriver_updated/src/modules/user/map/presentation/screens/currentlocation_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class SavedAddressesScreen extends StatefulHookConsumerWidget {
  final bool isSelectingForBooking;
  final double? latitude;
  final double? longitude;

  const SavedAddressesScreen({
    super.key,
    this.isSelectingForBooking = false,
    this.latitude,
    this.longitude,
  });

  @override
  // ignore: library_private_types_in_public_api
  _SavedAddressesScreenState createState() => _SavedAddressesScreenState();
}

class _SavedAddressesScreenState extends ConsumerState<SavedAddressesScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(addressProvider).getAddressList());
  }

  @override
  Widget build(BuildContext context) {
    final address = ref.watch(addressProvider);
    final addressList = address.getAddressListData?.data;

    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(value: 'Saved Addresses'),
          Expanded(
            child: addressList == null
                ? const Center(child: CircularProgressIndicator())
                : addressList.isEmpty
                    ? const Center(child: Text('No addresses saved yet.'))
                    : ListView.builder(
                        itemCount: addressList.length,
                        itemBuilder: (context, index) {
                          final addressItem = addressList[index];
                          return Container(
                            padding: const EdgeInsets.all(8),
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.primaryWhite,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 4,
                                  spreadRadius: 2,
                                  color: AppColors.borderGrey,
                                  offset: Offset(2, 2),
                                ),
                              ],
                            ),
                            child: ListTile(
                              leading: const Icon(Icons.location_on,
                                  color: AppColors.appColor2),
                              trailing: IconButton(
                                  onPressed: () {
                                    PrimaryDialog(
                                      title: 'Delete Address',
                                      content:
                                          'Are you sure you want to delete this address?',
                                      onConfirm: () async {
                                        await ref
                                            .read(addressProvider)
                                            .deleteAddress(addressItem.id ?? 0);
                                        appPrint(
                                            'Address deleted: ${addressItem.address}');
                                        appPrint(
                                            "Address deleted:${ref.read(bookingProvider).addressController.text}");
                                        if (addressItem.address ==
                                            ref
                                                .read(bookingProvider)
                                                .addressController
                                                .text) {
                                          ref
                                              .read(bookingProvider)
                                              .addressController
                                              .text = '';
                                        }
                                      },
                                    ).execute();
                                  },
                                  icon: const Icon(CupertinoIcons.delete)),
                              title: Text(addressItem.address ?? 'No address'),
                            ),
                          );
                        },
                      ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: PrimaryButton(
              text: 'Add New Address',
              textColor: AppColors.primaryWhite,
              onTap: () async {
                final newAddress =
                    await AppRouter.push(const GetUserCurrentLocation());
                if (newAddress != null) {}
              },
            ),
          ),
        ],
      ),
    );
  }
}

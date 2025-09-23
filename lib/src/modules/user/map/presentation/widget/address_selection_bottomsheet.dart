import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/components/reusalble_loader.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/modules/driver/map/presentation/controller/map_controller.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/confrim_address_entity.dart';
import 'package:edriver_updated/src/modules/user/map/presentation/controller/address_provider.dart';
import 'package:edriver_updated/src/modules/user/map/presentation/screens/currentlocation_screen.dart';
import 'package:edriver_updated/src/modules/user/map/presentation/widget/add_address_selection_bottomsheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class AddressSelectionBottomSheet extends StatefulHookConsumerWidget {
  const AddressSelectionBottomSheet({super.key});

  @override
  AddressSelectionBottomSheetState createState() =>
      AddressSelectionBottomSheetState();
}

class AddressSelectionBottomSheetState
    extends ConsumerState<AddressSelectionBottomSheet> {
  String? selectedAddress;

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(addressProvider).getAddressList());
  }

  @override
  Widget build(BuildContext context) {
    final addressConfrim = ref.watch(addressProvider);
    final addressList = addressConfrim.getAddressListData?.data;
    final locationNotifier = ref.watch(locationProvider);
    final isLoading = ref.watch(modalLoadingProvider);

    final LatLng? currentLatLng = locationNotifier.currentLatLng;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Center(
            child: Container(
              height: 5,
              width: 50,
              color: Colors.grey[300],
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Can you confirm if this is your location?",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.my_location),
            title: const Text("Use my current location"),
            onTap: () {
              Navigator.pop(context);
              AppRouter.push(const GetUserCurrentLocation());
            },
          ),
          Expanded(
            child: addressList == null
                ? const Center(child: CircularProgressIndicator())
                : addressList.isEmpty
                    ? const Center(child: Text('No addresses saved yet.'))
                    : ListView.builder(
                        itemCount: addressList.length,
                        itemBuilder: (context, index) {
                          final addressItem = addressList[index];
                          final address = addressItem.address ?? 'No address';
                          return Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 6),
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
                            child: RadioListTile<String>(
                              value: address,
                              groupValue: selectedAddress,
                              onChanged: (value) {
                                setState(() {
                                  selectedAddress = value;
                                });
                              },
                              title: Text(address),
                              secondary: IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    builder: (context) => AddAddressBottomSheet(
                                      initialAddress: addressItem.address ?? '',
                                      initialLatLng: LatLng(
                                        double.parse(
                                            addressItem.position?.lat ?? '0'),
                                        double.parse(
                                            addressItem.position?.long ?? '0'),
                                      ),
                                      isUpdate: true,
                                      addressId: addressItem.id,
                                    ),
                                  );
                                },
                                icon: const Icon(
                                  CupertinoIcons.pencil,
                                  color: AppColors.appColor,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              AppRouter.push(const GetUserCurrentLocation());
            },
            child: const Text("Select a different location"),
          ),
          PrimaryButton(
            loader: isLoading,
            text: 'Confirm Address',
            onTap: () async {
              if (kDebugMode) {
                print('Selected Address: $selectedAddress');
              }

              if (currentLatLng == null || selectedAddress == null) {
                AppRouter.back();
                Prompts.showSnackBar('Please select an address and location.');
                return;
              }

              final selected = addressList?.firstWhere(
                (element) => element.address == selectedAddress,
              );
              if (selected == null) {
                Prompts.showSnackBar('Selected address not found.');
                return;
              }

              ref.read(modalLoadingProvider.notifier).setLoading(true);

              if (kDebugMode) {
                print('Confirming address: ${selected.address}');
              }
              try {
                await addressConfrim.confrimAddress(
                  ConfrimAddressEntity(
                    address: selected.address ?? '',
                    label: selected.label ?? 'Work',
                    nearestLandmark:
                        selected.nearestLandmark ?? 'Cambridge School',
                    position: Position(
                      lat: currentLatLng.latitude,
                      long: currentLatLng.longitude,
                    ),
                  ),
                  address: selected.address ?? '',
                  latitude: currentLatLng.latitude,
                  longitude: currentLatLng.longitude ,
                );
              } catch (e) {
                if (kDebugMode) print('Confirm address error: $e');
                Prompts.showSnackBar('Failed to confirm address.');
              } finally {
                ref.read(modalLoadingProvider.notifier).setLoading(false);
              }
            },
          ),
        ],
      ),
    );
  }
}

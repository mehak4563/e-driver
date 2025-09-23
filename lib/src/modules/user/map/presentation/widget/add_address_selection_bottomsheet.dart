import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/components/reusalble_loader.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/confrim_address_entity.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/update_address_list_entity.dart'
    as update;
import 'package:edriver_updated/src/modules/user/map/presentation/controller/address_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddAddressBottomSheet extends ConsumerStatefulWidget {
  final String initialAddress;
  final LatLng initialLatLng;
  final bool isUpdate;
  final int? addressId;

  const AddAddressBottomSheet({
    super.key,
    required this.initialAddress,
    required this.initialLatLng,
    this.isUpdate = false,
    this.addressId,
  });

  @override
  ConsumerState<AddAddressBottomSheet> createState() =>
      _AddAddressBottomSheetState();
}

class _AddAddressBottomSheetState extends ConsumerState<AddAddressBottomSheet> {
  final _formKey = GlobalKey<FormState>();
  String? _landmark;
  String? _label;
  late final TextEditingController _addressController;

  @override
  void initState() {
    super.initState();
    _addressController = TextEditingController(text: widget.initialAddress);
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(modalLoadingProvider);

    return SingleChildScrollView(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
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
        child: Form(
          key: _formKey,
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
              Text(
                widget.isUpdate ? "Update Address" : "Add a new address",
                style:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              CustomTextField(
                controller: _addressController,
                hint: "Enter your address",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an address';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              CustomTextField(
                hint: "Note to rider - e.g. landmark",
                onChanged: (value) => _landmark = value,
                maxLines: 3,
              ),
              const SizedBox(height: 20),
              const Text("Add a label"),
              Wrap(
                spacing: 8,
                children: [
                  ChoiceChip(
                    label: const Text("Home"),
                    selected: _label == "Home",
                    onSelected: (selected) {
                      setState(() {
                        _label = selected ? "Home" : null;
                      });
                    },
                  ),
                  ChoiceChip(
                    label: const Text("Work"),
                    selected: _label == "Work",
                    onSelected: (selected) {
                      setState(() {
                        _label = selected ? "Work" : null;
                      });
                    },
                  ),
                  ChoiceChip(
                    label: const Text("Partner"),
                    selected: _label == "Partner",
                    onSelected: (selected) {
                      setState(() {
                        _label = selected ? "Partner" : null;
                      });
                    },
                  ),
                  ChoiceChip(
                    label: const Text("Other"),
                    selected: _label == "Other",
                    onSelected: (selected) {
                      setState(() {
                        _label = selected ? "Other" : null;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              PrimaryButton(
                loader: isLoading,
                text: widget.isUpdate ? "Update Address" : "Save and continue",
                onTap: () async {
                  if (_formKey.currentState!.validate()) {
                    final notifier = ref.read(addressProvider.notifier);

                    ref.read(modalLoadingProvider.notifier).setLoading(true);

                    try {
                      if (widget.isUpdate && widget.addressId != null) {
                        await notifier.updateAddress(
                          update.UpdateAddressListEntity(
                            id: widget.addressId!,
                            address: _addressController.text,
                            label: _label ?? "Other",
                            nearestLandmark: _landmark ?? "", 
                            position: update.Position(
                              lat: widget.initialLatLng.latitude,
                              long: widget.initialLatLng.longitude,
                            ),
                          ),
                          address: _addressController.text,
                          latitude: widget.initialLatLng.latitude,
                          longitude: widget.initialLatLng.longitude,
                        );
                      } else {
                        await notifier.confrimAddress(
                          ConfrimAddressEntity(
                            address: _addressController.text,
                            label: _label ?? "Other",
                            nearestLandmark: _landmark ?? "",
                            position: Position(
                              lat: widget.initialLatLng.latitude,
                              long: widget.initialLatLng.longitude,
                            ),
                          ),
                          address: _addressController.text,
                          latitude: widget.initialLatLng.latitude,
                          longitude: widget.initialLatLng.longitude,
                        );
                      }
                    } catch (e) {
                      Prompts.showSnackBar('Something went wrong: $e');
                      
                    } finally {
                      ref.read(modalLoadingProvider.notifier).setLoading(false);
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

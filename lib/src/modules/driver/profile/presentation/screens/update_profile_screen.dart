import 'dart:io';
import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_profile_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/presentation/provider/profile_provider.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class UpdateProfileScreen extends StatefulHookConsumerWidget {
  const UpdateProfileScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<UpdateProfileScreen> createState() =>
      _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends ConsumerState<UpdateProfileScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _loadProfileData() {}

  void _onMainPriceChanged(String value) {
    final price = int.tryParse(value);
    if (price != null && price > 0) {
      ref.read(profileProvider.notifier).updateMainPrice(price);
    }
  }

  void _onOptionalPriceChanged(String value) {
    final price = int.tryParse(value);
    if (price != null && price >= 200) {
      ref.read(profileProvider.notifier).updateOptionalPrice(price);
    } else if (price != null && price < 200) {
      Prompts.showSnackBar('Optional price cannot be less than 200');
    }
  }

  void _onShorterRideHoursChanged(int hours) {
    ref.read(profileProvider.notifier).updateShorterRideHours(hours);
  }

  void _selectRecommendedPrice(int price, TextEditingController controller) {
    controller.text = price.toString();
    ref.read(profileProvider.notifier).selectRecommendedPrice(price);
  }

  void _selectOptionalPrice(int price, TextEditingController controller) {
    controller.text = price.toString();
    ref.read(profileProvider.notifier).selectOptionalPrice(price);
  }

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  @override
  Widget build(BuildContext context) {
    final profileState = ref.watch(profileProvider);

    final nameController = useTextEditingController();
    final phoneController = useTextEditingController();
    final emailController = useTextEditingController();
    final mainPriceController = useTextEditingController();
    final optionalPriceController = useTextEditingController();

    useEffect(() {
      if (profileState.mainPrice > 0) {
        mainPriceController.text = profileState.mainPrice.toString();
      }
      if (profileState.optionalPrice > 0) {
        optionalPriceController.text = profileState.optionalPrice.toString();
      }
      return null;
    }, [profileState.mainPrice, profileState.optionalPrice]);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Update Profile'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: AppInsets.all(all: 16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50.r,
                      backgroundColor: AppColors.borderGrey,
                      backgroundImage: profileState.imagePath.isNotEmpty
                          ? FileImage(File(profileState.imagePath))
                          : profileState.profileData?.data?.profile
                                      ?.profilePicture !=
                                  null
                              ? NetworkImage(profileState.profileData!.data!
                                  .profile!.profilePicture!) as ImageProvider
                              : null,
                      child: profileState.profileData?.data?.profile
                                      ?.profilePicture ==
                                  null &&
                              profileState.imagePath.isEmpty
                          ? Icon(
                              Icons.person,
                              size: 50.r,
                              color: AppColors.primaryDGrey,
                            )
                          : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () {
                          profileState.imageChanger();
                        },
                        child: Container(
                          padding: AppInsets.all(all: 8),
                          decoration: BoxDecoration(
                            color: AppColors.logoColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.primaryWhite,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            color: AppColors.primaryWhite,
                            size: 20.r,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              30.ph,

              _buildSectionTitle('Personal Information'),
              16.ph,

              CustomTextField(
                hint: 'Enter your name',
                label: 'Full Name',
                validator: Validator.validateValue,
                prefixIcon: const Icon(
                  Icons.person_2_outlined,
                  color: AppColors.appColor2,
                ),
                controller: nameController
                  ..text = profileState.profileData?.data?.profile?.name ?? '',
              ),
              16.ph,

              CustomTextField(
                enabled: false,
                controller: phoneController
                  ..text = profileState.profileData?.data?.profile?.phone ?? '',
                label: 'Phone Number',
                validator: Validator.validateMobile,
                prefixIcon: const Icon(
                  Icons.phone_android_outlined,
                  color: AppColors.appColor2,
                ),
                keyboardType: TextInputType.phone,
              ),
              16.ph,
              CustomTextField(
                enabled: false,
                controller: emailController
                  ..text = profileState.profileData?.data?.profile?.email ?? '',
                prefixIcon: const Icon(
                  Icons.email_outlined,
                  color: AppColors.appColor2,
                ),
                keyboardType: TextInputType.phone,
              ),

              30.ph,

              _buildSectionTitle('Pricing Criteria'),
              16.ph,

              // Container 1 - Main Pricing
              Container(
                padding: AppInsets.all(all: 16),
                decoration: BoxDecoration(
                  color: AppColors.primaryWhite,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.borderGrey),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.borderGrey.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Main Pricing',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryBlack,
                      ),
                    ),
                    12.ph,
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: mainPriceController,
                            hint: 'Enter your price',
                            label: 'Price',
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter price';
                              }
                              final price = int.tryParse(value);
                              if (price == null || price <= 0) {
                                return 'Please enter valid price';
                              }
                              return null;
                            },
                            keyboardType: TextInputType.number,
                            onChanged: (value) => _onMainPriceChanged(
                              value,
                            ),
                          ),
                        ),
                        12.pw,
                        Text(
                          'Per Hour',
                          style: TextStyle(
                            color: AppColors.appColor2,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    16.ph,
                    Row(
                      children: [
                        Text(
                          'Recommended:',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryDGrey,
                          ),
                        ),
                        10.pw,
                        _buildRecommendedChip('150', 150, mainPriceController),
                        8.pw,
                        _buildRecommendedChip('175', 175, mainPriceController),
                      ],
                    ),
                  ],
                ),
              ),

              16.ph,

              Container(
                padding: AppInsets.all(all: 16),
                decoration: BoxDecoration(
                  color: AppColors.primaryWhite,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.borderGrey),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.borderGrey.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Optional Pricing for Shorter Rides',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primaryBlack,
                      ),
                    ),
                    12.ph,
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: optionalPriceController,
                            hint: 'Enter optional price',
                            label: 'Price',
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter price';
                              }
                              final price = int.tryParse(value);
                              if (price == null || price < 200) {
                                return 'Price must be at least 200';
                              }
                              return null;
                            },
                            keyboardType: TextInputType.number,
                            onChanged: (value) => _onOptionalPriceChanged(
                              value,
                            ),
                          ),
                        ),
                        12.pw,
                        Text(
                          'Per Hour',
                          style: TextStyle(
                            color: AppColors.appColor2,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    16.ph,
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<int>(
                            decoration: InputDecoration(
                              labelText: 'Minimum how many hours',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                            ),
                            value: profileState.shorterRideHours,
                            items: [1, 2, 3, 4].map((int hour) {
                              return DropdownMenuItem<int>(
                                value: hour,
                                child: Text('$hour Hour${hour > 1 ? 's' : ''}'),
                              );
                            }).toList(),
                            onChanged: (int? value) {
                              if (value != null) {
                                _onShorterRideHoursChanged(
                                  value,
                                );
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    16.ph,
                    Row(
                      children: [
                        Text(
                          'Recommended:',
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppColors.primaryDGrey,
                          ),
                        ),
                        10.pw,
                        _buildOptionalChip('200', 200, optionalPriceController),
                        8.pw,
                        _buildOptionalChip('220', 220, optionalPriceController),
                      ],
                    ),
                  ],
                ),
              ),

              30.ph,

              SizedBox(
                width: double.infinity,
                child: PrimaryButton(
                  text: 'Update Profile',
                  loader: profileState.hasLoader(ApiRoutes.updateProfile),
                  onTap: () async {
                    if (_formKey.currentState!.validate()) {
                      await profileState.updateDriverProfile(
                        entity: UpdateDriverProfileEntity(
                          name: nameController.text,
                          email: AuthHandler.ref.user?.email,
                        ),
                        imagePath: profileState.imagePath.isEmpty
                            ? profileState.updateDriverProfileData?.data?.user
                                    ?.image ??
                                ''
                            : profileState.imagePath,
                      );

                      if (profileState.updateDriverProfileData?.success ==
                          true) {
                        Prompts.showSnackBar(
                          'Profile updated successfully!',
                          color: AppColors.appColor,
                        );
                      }
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRecommendedChip(
      String text, int price, TextEditingController controller) {
    return GestureDetector(
      onTap: () => _selectRecommendedPrice(price, controller),
      child: Text(
        '$text Pkr',
        style: TextStyle(
          color: AppColors.appColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildOptionalChip(
      String text, int price, TextEditingController controller) {
    return GestureDetector(
      onTap: () => _selectOptionalPrice(price, controller),
      child: Text(
        '$text Pkr',
        style: TextStyle(
          color: AppColors.appColor,
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18.sp,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryBlack,
      ),
    );
  }
}

import 'dart:io';

import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/services/registry_service/di.dart';
import 'package:edriver_updated/src/core/utils/app_helpers.dart';
import 'package:edriver_updated/src/core/utils/buffers.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/driver_profile.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_bankdetails_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_cnic_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_license_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_profile.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_bankdetails_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_cnic_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_license_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_profile_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/repository/profile_repo.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/usecase/get_driver_profile_usecase.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/usecase/update_bankdetail_usecase.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/usecase/update_cnic_usecase.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/usecase/update_license_usecase.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/usecase/update_profile_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

final profileProvider = ChangeNotifierProvider.autoDispose(
  (ref) => ProfileProvider(),
);

class ProfileProvider extends ChangeNotifier with Buffers {
  XFile? image;
  String imagePath = '';

  void imageChanger() async {
    image = await AppHelpers.pick();
    imagePath = image?.path ?? '';
    notifyListeners();
  }

  // Pricing Logic Variables
  int? selectedHours;
  int perHourRate = 150;
  int totalPrice = 0;
  bool isPerHourEditable = true;

  // New Pricing Logic Variables
  int mainPrice = 150;
  int optionalPrice = 200;
  int? shorterRideHours;
  bool isMainPriceEditable = true;
  bool isOptionalPriceEditable = true;

  // Pricing Logic Methods
  void updateHours(int hours) {
    selectedHours = hours;
    _calculatePerHourRate();
    _calculateTotal();
    notifyListeners();
  }

  void updatePerHourRate(int rate) {
    if (isPerHourEditable) {
      perHourRate = rate;
      _calculateTotal();
      notifyListeners();
    }
  }

  void _calculatePerHourRate() {
    if (selectedHours == null) {
      perHourRate = 150;
      isPerHourEditable = true;
      return;
    }

    if (selectedHours! < 4) {
      perHourRate = 200;
      isPerHourEditable = false;
    } else {
      perHourRate = 150;
      isPerHourEditable = true;
    }
  }

  void _calculateTotal() {
    if (selectedHours != null && perHourRate > 0) {
      totalPrice = selectedHours! * perHourRate;
    } else {
      totalPrice = 0;
    }
  }

  void resetPricing() {
    selectedHours = null;
    perHourRate = 150;
    totalPrice = 0;
    isPerHourEditable = true;
    notifyListeners();
  }

  // New Pricing Methods
  void updateMainPrice(int price) {
    mainPrice = price;
    notifyListeners();
  }

  void updateOptionalPrice(int price) {
    if (price >= 200) {
      optionalPrice = price;
      notifyListeners();
    }
  }

  void updateShorterRideHours(int hours) {
    if (hours >= 1 && hours <= 4) {
      shorterRideHours = hours;
      notifyListeners();
    }
  }

  void selectRecommendedPrice(int price) {
    mainPrice = price;
    notifyListeners();
  }

  void selectOptionalPrice(int price) {
    if (price >= 200) {
      optionalPrice = price;
      notifyListeners();
    }
  }

  final selectedBank = ValueNotifier<String?>(null);

  final ValueNotifier<DateTime?> licenseIssueDate =
      ValueNotifier<DateTime?>(null);
  final ValueNotifier<DateTime?> licenseExpiryDate =
      ValueNotifier<DateTime?>(null);

  final ValueNotifier<DateTime?> cnicIssueDate = ValueNotifier<DateTime?>(null);
  final ValueNotifier<DateTime?> cnicExpiryDate =
      ValueNotifier<DateTime?>(null);

  void setLicenseIssueDate(DateTime date) {
    licenseIssueDate.value = date;
    notifyListeners();
  }

  void setLicenseExpiryDate(DateTime date) {
    licenseExpiryDate.value = date;
    notifyListeners();
  }

  void setCnicIssueDate(DateTime date) {
    cnicIssueDate.value = date;
    notifyListeners();
  }

  void setCnicExpiryDate(DateTime date) {
    cnicExpiryDate.value = date;
    notifyListeners();
  }

  XFile? pickedImage;
  File? loadedImage;

  captureImage(BuildContext context) async {
    pickedImage = await AppHelpers.selectImageSource(context);
    if (kDebugMode) {
      print("***PATH: ${pickedImage?.name}***");
    }
    loadedImage = File(pickedImage!.path);
    if (kDebugMode) {
      print("***PATH: ${loadedImage!.absolute}***");
    }
    notifyListeners();
  }

  XFile? pickedImageNicFront;
  File? loadedImageNicFront;

  captureImageNicFront(BuildContext context) async {
    pickedImageNicFront = await AppHelpers.selectImageSource(context);
    if (kDebugMode) {
      print("***PATH: ${pickedImageNicFront!.name}***");
    }
    loadedImageNicFront = File(pickedImageNicFront!.path);
    if (kDebugMode) {
      print("***PATH: ${loadedImageNicFront!.absolute}***");
    }
    notifyListeners();
  }

  XFile? pickedImageNicBack;
  File? loadedImageNicBack;

  captureImageNicBack(BuildContext context) async {
    pickedImageNicBack = await AppHelpers.selectImageSource(context);
    if (kDebugMode) {
      print("***PATH: ${pickedImageNicBack!.name}***");
    }
    loadedImageNicBack = File(pickedImageNicBack!.path);
    if (kDebugMode) {
      print("***PATH: ${loadedImageNicBack!.absolute}***");
    }
    notifyListeners();
  }

  XFile? pickedImageLicenseBack;
  File? loadedImageLicenseBack;

  captureLicenseBack(BuildContext context) async {
    pickedImageLicenseBack = await AppHelpers.selectImageSource(context);
    if (kDebugMode) {
      print("***PATH: ${pickedImageLicenseBack!.name}***");
    }
    loadedImageLicenseBack = File(pickedImageLicenseBack!.path);
    if (kDebugMode) {
      print("***PATH: ${loadedImageLicenseBack!.absolute}***");
    }
    notifyListeners();
  }

  XFile? pickedImageLicenseFront;
  File? loadedImageLicenseFront;

  captureImageLicenseFront(BuildContext context) async {
    pickedImageLicenseFront = await AppHelpers.selectImageSource(context);
    if (kDebugMode) {
      print("***PATH: ${pickedImageLicenseFront?.name}***");
    }
    loadedImageLicenseFront = File(pickedImageLicenseFront!.path);
    if (kDebugMode) {
      print("***PATH: ${loadedImageLicenseFront!.absolute}***");
    }
    notifyListeners();
  }

  final GetDriverProfileUsecase _getDriverProfileUsecase =
      GetDriverProfileUsecase(locator<DriverProfileRepository>());

  final UpdateLicenseUsecase _updateLicenseUsecase =
      UpdateLicenseUsecase(locator<DriverProfileRepository>());

  final UpdateDriverProfileUsecase _updateDriverProfileUsecase =
      UpdateDriverProfileUsecase(locator<DriverProfileRepository>());

  final UpdateCnicUsecase _updateCnicUsecase =
      UpdateCnicUsecase(locator<DriverProfileRepository>());

  final UpdateBankDetailsUsecase _updateBankDetailsUsecase =
      UpdateBankDetailsUsecase(locator<DriverProfileRepository>());

  GetDriverProfile? profileData;

  Future<void> getProfile() async {
    await executeAPI(
      apiEndPoint: ApiRoutes.getDriverProfile,
      onSuccess: () async {
        profileData = await _getDriverProfileUsecase.execute();
        Prompts.showSnackBar(profileData?.message ?? '');
      },
    );
  }

  UpdateBankDetailsModel? updateBankDetailsData;
  Future<void> updateBankDetails(UpdateBankDetailsEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.updateBankDetails,
      onSuccess: () async {
        updateBankDetailsData = await _updateBankDetailsUsecase.execute(entity);
        Prompts.showSnackBar(profileData?.message ?? '');
      },
    );
  }

  UpdateDriverProfileModel? updateDriverProfileData;

  Future<void> updateDriverProfile(
      {required UpdateDriverProfileEntity entity,
      required String imagePath}) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.updateProfile,
      onSuccess: () async {
        updateDriverProfileData =
            await _updateDriverProfileUsecase.execute(entity, imagePath);
      },
    );
  }

  UpdateLicenseModel? updateLicenseData;

  Future<void> postLicense(
      {required UpdateLicenseEntity entity,
      required String licenseFrontImage,
      required String licenseBackImage}) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.updateLicense,
      onSuccess: () async {
        updateLicenseData = await _updateLicenseUsecase.execute(
            entity, licenseFrontImage, licenseBackImage);
        Prompts.showSnackBar(updateLicenseData?.message ?? '');
      },
    );
  }

  UpdateCnicModel? updateCnicData;

  Future<void> updateCnic(
      {required UpdateCnicEntity entity,
      required String cnicFrontImage,
      required String cnicBackImage}) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.updateCnic,
      onSuccess: () async {
        updateCnicData = await _updateCnicUsecase.execute(
            entity, cnicFrontImage, cnicBackImage);
        Prompts.showSnackBar(updateCnicData?.message ?? '');
      },
    );
  }
}

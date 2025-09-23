import 'dart:io';

import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/core/services/local_db_service/shared_preferences.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/services/registry_service/di.dart';
import 'package:edriver_updated/src/core/utils/app_helpers.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/core/utils/buffers.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/basic_info_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/cnic_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/get_bank_detail_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/get_registation_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/license_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/phone_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/post_bank_details_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/post_confrimation_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/post_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/bank_details_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/basic_info_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/cnic_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/license_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/phone_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/post_confrimation_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/post_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/usecases/bank_details_usecase.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/usecases/basic_info_usecase.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/usecases/cnic_usecase.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/usecases/get_bank_details_usecase.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/usecases/get_registrationusecase.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/usecases/license_usecase.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/usecases/phone_registration_usecase.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/usecases/post_confrim_registration_usecase.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/usecases/registration_usecase.dart';
import 'package:edriver_updated/src/modules/driver/authentication/presentation/screens/Registration/register_screen.dart';
import 'package:edriver_updated/src/modules/driver/dashboard/presentataion/screens/bottom_nav_bar.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import '../../domain/entities/register_entity.dart';

final driverRegistrationProvider =
    ChangeNotifierProvider.autoDispose((_) => DriverRegistrationProvider());

class DriverRegistrationProvider extends ChangeNotifier with Buffers {
  List<RegisterOptionsEntity> options = [
    RegisterOptionsEntity(
      title: 'Basic Information',
      selected: false,
    ),
    RegisterOptionsEntity(
      title: 'CNIC',
      selected: false,
    ),
    RegisterOptionsEntity(
      title: 'License',
      selected: false,
    ),
    RegisterOptionsEntity(
      title: 'Bank Details',
      selected: false,
    ),
  ];

  void complete(String title) {
    final option = options.firstWhere(
      (opt) => opt.title == title,
      orElse: () => throw Exception('Option not found'),
    );
    option.selected = true;
    notifyListeners();
  }

  final selectedBank = ValueNotifier<String?>(null);
  final List<String> banks = [
    'Mezan',
    'UBL',
    'Habib bank limited',
  ];

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController addressController;
  late TextEditingController licenseNumberController;
  late TextEditingController nicController;
  late TextEditingController accountNumber;
  late TextEditingController passController;
  late TextEditingController confirmPassController;
  final registrationFormKey = GlobalKey<FormState>();
  final ValueNotifier<DateTime?> cnicIssueDate = ValueNotifier<DateTime?>(null);
  final ValueNotifier<DateTime?> cnicExpiryDate =
      ValueNotifier<DateTime?>(null);

  final ValueNotifier<DateTime?> licenseIssueDate =
      ValueNotifier<DateTime?>(null);
  final ValueNotifier<DateTime?> licenseExpiryDate =
      ValueNotifier<DateTime?>(null);

  bool isLoading = false;
  bool isButtonEnabled = false;

  final Prefs _prefs = locator<Prefs>();

  DriverRegistrationProvider() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    addressController = TextEditingController();
    licenseNumberController = TextEditingController();
    nicController = TextEditingController();
    accountNumber = TextEditingController();
    passController = TextEditingController();
    confirmPassController = TextEditingController();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    licenseNumberController.dispose();
    nicController.dispose();
    cnicIssueDate.dispose();
    cnicExpiryDate.dispose();
    accountNumber.dispose();
    passController.dispose();
    confirmPassController.dispose();
    super.dispose();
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

  XFile? pickedProfileImage;
  File? loadedProfileImage;

  captureProfileImage(BuildContext context) async {
    pickedProfileImage = await AppHelpers.selectImageSource(context);
    if (kDebugMode) {
      print("***PATH: ${pickedProfileImage!.name}***");
    }
    loadedProfileImage = File(pickedProfileImage!.path);
    if (kDebugMode) {
      print("***PATH: ${loadedProfileImage!.absolute}***");
    }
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

  void setLicenseIssueDate(DateTime date) {
    licenseIssueDate.value = date;
    notifyListeners();
  }

  void setLicenseExpiryDate(DateTime date) {
    licenseExpiryDate.value = date;
    notifyListeners();
  }

  void clearInstructorDetails() {
    if (kDebugMode) {
      print("CLEAR INSTRUCTOR");
    }
    // pickedImageLicenseBack = null;
    // pickedImageNicBack = null;
    // pickedImageLicenseFront = null;
    // pickedImageNicFront = null;
    // pickedProfileImage = null;
  }

  void toggleLoading() {
    isLoading = !isLoading;
    notifyListeners();
  }

  bool validateRegistration() {
    if (registrationFormKey.currentState?.validate() ?? false) {
      registrationFormKey.currentState?.save();
      appPrint("Form is valid.");
      return true;
    } else {
      appPrint("Form is invalid.");
      return false;
    }
  }

  Future<void> submitRegistration() async {
    if (!validateRegistration()) return;

    toggleLoading();

    try {
      await _prefs.store("driver_name", nameController.text);
      await _prefs.store("driver_email", emailController.text);
      await _prefs.store("driver_phone", phoneController.text);
      await _prefs.store("driver_address", addressController.text);
      await _prefs.store("driver_license_number", licenseNumberController.text);

      appPrint("Driver registration data saved successfully.");
    } catch (e) {
      appPrint("Error during registration: $e");
    } finally {
      toggleLoading();
    }
  }

  XFile? image;
  String imagePath = '';

  void imageChanger() async {
    image = await AppHelpers.pick();
    imagePath = image?.path ?? '';
    notifyListeners();
  }

  final BasicInfoUsecase _basicInformationUsecase =
      BasicInfoUsecase(locator<DriverAuthRepository>());

  final RegistrationUsecase _registrationUsecase =
      RegistrationUsecase(locator<DriverAuthRepository>());

  final CNICUsecase _cnicUsecase = CNICUsecase(locator<DriverAuthRepository>());

  final GetRegistrationUsecase _getRegistrationUsecase =
      GetRegistrationUsecase(locator<DriverAuthRepository>());

  final PhoneRegistrationUsecase _phoneRegistrationUsecase =
      PhoneRegistrationUsecase(locator<DriverAuthRepository>());

  final LicenseUsecase _licenseUsecase =
      LicenseUsecase(locator<DriverAuthRepository>());

  final GetBankDetailsUsecase _getBankDetailsUsecase =
      GetBankDetailsUsecase(locator<DriverAuthRepository>());

  final BankDetailsUsecase _bankDetailsUsecase =
      BankDetailsUsecase(locator<DriverAuthRepository>());

  final PostConfrimRegistrationUsecase _postConfrimRegistrationUsecase =
      PostConfrimRegistrationUsecase(locator<DriverAuthRepository>());

  BasicInfoModel? basinInfoData;

  Future<void> basicInfo(
      {required BasicInfoEntity entity, required String imagePath}) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.basicInformation,
      onSuccess: () async {
        basinInfoData =
            await _basicInformationUsecase.execute(entity, imagePath);
        AppRouter.back();
      },
    );
  }

  PostConfirmRegistrationModel? confrimRegistrationData;

  Future<void> postConfrimRegistration(
      PostConfirmRegistrationEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.postConfirmRegistration,
      onSuccess: () async {
        confrimRegistrationData =
            await _postConfrimRegistrationUsecase.execute(entity);
        AppRouter.pushReplacement(const BottomNavBar());
      },
    );
  }

  GetBankDetailsModel? bankDetailsData;
  Future<void> getBankDetails() async {
    await executeAPI(
      apiEndPoint: ApiRoutes.getBankDetails,
      onSuccess: () async {
        bankDetailsData = await _getBankDetailsUsecase.execute();

        //   final fetchedBanks = bankDetailsData?.data?.banks
        //           ?.map((e) => e.bankName)
        //           .whereType<String>()
        //           .toList() ??
        //       [];

        // fetchedBanks;\
      },
    );
  }

  PostBankModel? bankData;

  Future<void> postBankDetails(BankDetailsEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.postBankDetails,
      onSuccess: () async {
        bankData = await _bankDetailsUsecase.execute(entity);
        Prompts.showSnackBar('bank details added successfully');
        AppRouter.back();
      },
    );
  }

  GetRegistrationModel? getRegistartionData;

  Future<void> getRegistration({required String phoneNumber}) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.getRegistration,
      onSuccess: () async {
        getRegistartionData =
            await _getRegistrationUsecase.execute(phoneNumber);
      },
    );
  }

  LicenseModel? licenseData;

  Future<void> postLicense(
      {required LicenseEntity entity,
      required String licenseFrontImage,
      required String licenseBackImage}) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.postLicense,
      onSuccess: () async {
        licenseData = await _licenseUsecase.execute(
            entity, licenseFrontImage, licenseBackImage);
        Prompts.showSnackBar(licenseData?.message ?? '');
        AppRouter.back();
      },
    );
  }

  RegistrationModel? registrationData;

  Future<void> registration(RegistrationEntity entity) async {
    await executeAPI(
        apiEndPoint: ApiRoutes.confrimRegistration,
        onSuccess: () async {
          registrationData = await _registrationUsecase.execute(entity);
          Prompts.showSnackBar(registrationData?.message ?? '');
          AppRouter.push(RegisterHome(
            phoneNo: entity.phone ?? '',
          ));
        });
  }

  PhoneRegistrationModel? phoneRegistrationData;

  Future<void> phoneRegistration(PhoneRegistrationEntity entity) async {
    await executeAPI(
        apiEndPoint: ApiRoutes.phoneRegistration,
        onSuccess: () async {
          phoneRegistrationData =
              await _phoneRegistrationUsecase.execute(entity);
          Prompts.showSnackBar(phoneRegistrationData?.message ?? '');
          AppRouter.push(RegisterHome(
            phoneNo: entity.phone ?? '',
          ));
        });
  }

  CnicModel? cnicData;

  Future<void> cnic(
      {required CnicEntity entity,
      required String cnicFrontImage,
      required String cnicBackImage}) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.cnic,
      onSuccess: () async {
        appLog("CNIC API called with entity: ");
        appLog(entity.toJson().toString());
        appLog(cnicFrontImage);
        appLog(cnicBackImage);
        appLog("CNIC API called");
        cnicData =
            await _cnicUsecase.execute(entity, cnicFrontImage, cnicBackImage);
             AppRouter.push(RegisterHome(
            phoneNo: entity.phone ?? '',
          ));
        
      },
    );
  }
}

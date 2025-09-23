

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
///
/// In domain repository we write abstract layer of API to manage it from implementation layer.
///
///
abstract interface class DriverAuthRepository {
  Future<BasicInfoModel> basicInformation(BasicInfoEntity entity,String imagePath);
  Future<CnicModel> cnic(CnicEntity cnicEntity, String cnicFrontImage,
      String cnicBackImage);
  Future<RegistrationModel> registeration(RegistrationEntity entity);
  Future<GetRegistrationModel> getRegisteration(String phoneNumber);
  Future<PhoneRegistrationModel> phoneRegistration(PhoneRegistrationEntity entity);
  Future<LicenseModel> postLicense(LicenseEntity entity, String licenseFrontImage,
      String licenseBackImage);
  Future<GetBankDetailsModel> getBankDetails();

  Future<PostBankModel> postBankDetails(
      BankDetailsEntity entity);

  Future<PostConfirmRegistrationModel> postConfirmRegistration(
      PostConfirmRegistrationEntity entity);
  }

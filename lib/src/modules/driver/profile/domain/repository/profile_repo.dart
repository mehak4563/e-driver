import 'package:edriver_updated/src/modules/driver/profile/data/dtos/driver_profile.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_bankdetails_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_cnic_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_license_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_profile.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_bankdetails_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_cnic_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_license_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_profile_entity.dart';

///
/// In domain repository we write abstract layer of API to manage it from implementation layer.
///
///
abstract interface class DriverProfileRepository {
  Future<GetDriverProfile> getDriverProfile();
  Future<UpdateLicenseModel> updateLicense(UpdateLicenseEntity entity,
      String licenseFrontImage, String licenseBackImage);
  Future<UpdateDriverProfileModel> updateDriverProfile(
      UpdateDriverProfileEntity entity, String imagePath);

      Future<UpdateCnicModel> updateCnic(
      UpdateCnicEntity entity,String cnicFrontImage , String cnicBackImage);
      
  Future<UpdateBankDetailsModel> updateBankDetails(
      UpdateBankDetailsEntity entity);


}

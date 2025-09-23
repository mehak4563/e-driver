import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_license_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_license_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/repository/profile_repo.dart';


class UpdateLicenseUsecase {
  final DriverProfileRepository _driverProfileRepo;

  UpdateLicenseUsecase(this._driverProfileRepo);

  Future<UpdateLicenseModel> execute(UpdateLicenseEntity entity, String licenseFrontImage,
      String licenseBackImage) {
    return _driverProfileRepo.updateLicense(entity, licenseFrontImage, licenseBackImage);
  }
}

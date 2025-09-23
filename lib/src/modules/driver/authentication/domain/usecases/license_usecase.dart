
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/license_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/license_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';


class LicenseUsecase {
  final DriverAuthRepository _driverAuthRepo;

  LicenseUsecase(this._driverAuthRepo);

  Future<LicenseModel> execute(LicenseEntity entity, String licenseFrontImage,
      String licenseBackImage) {
    return _driverAuthRepo.postLicense(entity, licenseFrontImage, licenseBackImage);
  }
}

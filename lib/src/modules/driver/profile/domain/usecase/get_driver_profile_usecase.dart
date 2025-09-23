
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/driver_profile.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/repository/profile_repo.dart';


class GetDriverProfileUsecase {
  final DriverProfileRepository _driverProfileRepo;

  GetDriverProfileUsecase(this._driverProfileRepo);

  Future<GetDriverProfile> execute() {
    return _driverProfileRepo.getDriverProfile();
  }
}
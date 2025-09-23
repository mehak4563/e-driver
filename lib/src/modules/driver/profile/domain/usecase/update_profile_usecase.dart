
import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_profile.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_profile_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/repository/profile_repo.dart';


class UpdateDriverProfileUsecase {
  final DriverProfileRepository _driverAuthRepo;

  UpdateDriverProfileUsecase(this._driverAuthRepo);

  Future<UpdateDriverProfileModel> execute(UpdateDriverProfileEntity entity,String imagePath) {
    return _driverAuthRepo.updateDriverProfile(entity, imagePath);
  }
}

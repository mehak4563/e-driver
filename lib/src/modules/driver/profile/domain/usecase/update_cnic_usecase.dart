import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_cnic_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_cnic_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/repository/profile_repo.dart';


class UpdateCnicUsecase {
  final DriverProfileRepository _driverProfileRepo;

  UpdateCnicUsecase(this._driverProfileRepo);

  Future<UpdateCnicModel> execute(UpdateCnicEntity entity, String cnicFrontImage , String cnicBackImage) {
    return _driverProfileRepo.updateCnic(entity, cnicFrontImage, cnicBackImage);
  }
}

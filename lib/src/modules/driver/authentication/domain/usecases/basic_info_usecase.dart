
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/basic_info_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/basic_info_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';


class BasicInfoUsecase {
  final DriverAuthRepository _driverAuthRepo;

  BasicInfoUsecase(this._driverAuthRepo);

  Future<BasicInfoModel> execute(BasicInfoEntity entity,String imagePath) {
    return _driverAuthRepo.basicInformation(entity, imagePath);
  }
}

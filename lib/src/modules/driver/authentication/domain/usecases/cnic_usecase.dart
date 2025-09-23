
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/cnic_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/cnic_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';


class CNICUsecase {
  final DriverAuthRepository _driverAuthRepo;

  CNICUsecase(this._driverAuthRepo);

  Future<CnicModel> execute(CnicEntity cnicEntity, String cnicFrontImage,
      String cnicBackImage) {
    return _driverAuthRepo.cnic(cnicEntity, cnicFrontImage, cnicBackImage);
  }
}
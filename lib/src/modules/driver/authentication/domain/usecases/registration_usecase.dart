
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/post_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/post_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';


class RegistrationUsecase {
  final DriverAuthRepository _driverAuthRepo;

  RegistrationUsecase(this._driverAuthRepo);

  Future<RegistrationModel> execute(RegistrationEntity entity) {
    return _driverAuthRepo.registeration(entity);
  }
}

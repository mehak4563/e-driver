
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/phone_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/phone_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';


class PhoneRegistrationUsecase {
  final DriverAuthRepository _driverAuthRepo;

  PhoneRegistrationUsecase(this._driverAuthRepo);

  Future<PhoneRegistrationModel> execute(PhoneRegistrationEntity entity) {
    return _driverAuthRepo.phoneRegistration(entity);
  }
}

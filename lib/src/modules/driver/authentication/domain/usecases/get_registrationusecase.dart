
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/get_registation_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';


class GetRegistrationUsecase {
  final DriverAuthRepository _driverAuthRepo;

  GetRegistrationUsecase(this._driverAuthRepo);

  Future<GetRegistrationModel> execute(String phoneNumber) {
    return _driverAuthRepo.getRegisteration(phoneNumber);
  }
}

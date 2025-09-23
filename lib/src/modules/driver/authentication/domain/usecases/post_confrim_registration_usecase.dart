
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/post_confrimation_registration_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/post_confrimation_registration_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';


class PostConfrimRegistrationUsecase {
  final DriverAuthRepository _driverAuthRepo;

  PostConfrimRegistrationUsecase(this._driverAuthRepo);

  Future<PostConfirmRegistrationModel> execute(PostConfirmRegistrationEntity entity) {
    return _driverAuthRepo.postConfirmRegistration(entity);
  }
}

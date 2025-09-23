
import 'package:edriver_updated/src/modules/user/authentication/data/dto/registration_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/registration_entity.dart';

import '../repositories/auth_repo.dart';

class SignUpUseCase {
  final AuthRepository _authRepo;

  SignUpUseCase(this._authRepo);

  Future<SignUpModel> execute(SignUpEntity entity) {
    return _authRepo.signUp(entity);
  }
}

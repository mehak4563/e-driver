
import 'package:edriver_updated/src/modules/user/authentication/data/dto/sign_in_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/sign_in_entity.dart';

import '../repositories/auth_repo.dart';

class SignInUseCase {
  final AuthRepository _authRepo;

  SignInUseCase(this._authRepo);

  Future<SignInModel> execute(SignInEntity entity) {
    return _authRepo.logIn(entity);
  }
}

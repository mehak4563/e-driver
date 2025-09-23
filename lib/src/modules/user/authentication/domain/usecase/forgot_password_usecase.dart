
import 'package:edriver_updated/src/modules/user/authentication/data/dto/forgot_password_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/forgot_password_entity.dart';

import '../repositories/auth_repo.dart';

class ForgotPasswordUsecase {
  final AuthRepository _authRepo;

  ForgotPasswordUsecase(this._authRepo);

  Future<ForgotPasswordModel> execute(ForgotPasswordEntity entity) {
    return _authRepo.forgotPassword(entity);
  }
}

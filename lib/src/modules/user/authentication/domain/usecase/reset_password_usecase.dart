
import 'package:edriver_updated/src/modules/user/authentication/data/dto/reset_password_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/reset_password_entity.dart';

import '../repositories/auth_repo.dart';

class ResetPasswordUsecase {
  final AuthRepository _authRepo;

  ResetPasswordUsecase(this._authRepo);

  Future<ResetPasswordModel> execute(ResetPasswordEntity entity) {
    return _authRepo.resetPassword(entity);
  }
}

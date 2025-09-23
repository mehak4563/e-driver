
import 'package:edriver_updated/src/modules/user/authentication/data/dto/change_password_dto.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/change_password_entity.dart';

import '../repositories/auth_repo.dart';

class ChangePasswordUsecase {
  final AuthRepository _authRepo;

  ChangePasswordUsecase(this._authRepo);

  Future<ChangePasswordModel> execute(ChangePasswordEntity entity) {
    return _authRepo.changePassword(entity);
  }
}

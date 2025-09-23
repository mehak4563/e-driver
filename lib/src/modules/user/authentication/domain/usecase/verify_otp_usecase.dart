
import 'package:edriver_updated/src/modules/user/authentication/data/dto/verify_otp.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/verify_otp_entity.dart';

import '../repositories/auth_repo.dart';

class VerifyOtpUsecase {
  final AuthRepository _authRepo;

  VerifyOtpUsecase(this._authRepo);

  Future<VerifyOtpModel> execute(VerifyOtpEntity entity) {
    return _authRepo.verifyOtp(entity);
  }
}

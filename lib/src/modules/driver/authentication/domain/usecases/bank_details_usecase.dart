
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/post_bank_details_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/entities/bank_details_entity.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';


class BankDetailsUsecase {
  final DriverAuthRepository _driverAuthRepo;

  BankDetailsUsecase(this._driverAuthRepo);

  Future<PostBankModel> execute(BankDetailsEntity entity, ) {
    return _driverAuthRepo.postBankDetails(entity);
  }
}
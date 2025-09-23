
import 'package:edriver_updated/src/modules/driver/authentication/data/dtos/get_bank_detail_dto.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';


class GetBankDetailsUsecase {
  final DriverAuthRepository _driverAuthRepo;

  GetBankDetailsUsecase(this._driverAuthRepo);

  Future<GetBankDetailsModel> execute() {
    return _driverAuthRepo.getBankDetails();
  }
}

import 'package:edriver_updated/src/modules/driver/profile/data/dtos/update_bankdetails_dto.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/entities/update_bankdetails_entity.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/repository/profile_repo.dart';


class UpdateBankDetailsUsecase {
  final DriverProfileRepository _driverProfileRepo;

  UpdateBankDetailsUsecase(this._driverProfileRepo);

  Future<UpdateBankDetailsModel> execute(UpdateBankDetailsEntity entity, ) {
    return _driverProfileRepo.updateBankDetails(entity);
  }
}

import 'package:edriver_updated/src/modules/user/booking/data/dto/get_driver_list_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/get_driver_list_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/repository/booking_repo.dart';


class GetDriverListPackageUsecase {
  final BookingRepository _packageRepo;

  GetDriverListPackageUsecase(this._packageRepo);

  Future<GetDriverListModel> execute(GetDriverListEntity entity) {
    return _packageRepo.getDriverList(entity);
  }
}

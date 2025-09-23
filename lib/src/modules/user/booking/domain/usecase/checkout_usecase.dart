
import 'package:edriver_updated/src/modules/user/booking/data/dto/check_out_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/check_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/repository/booking_repo.dart';


class CheckoutUsecase {
  final BookingRepository _packageRepo;

  CheckoutUsecase(this._packageRepo);

  Future<CheckOutModel> execute(CheckOutEntity entity) {
    return _packageRepo.checkOut(entity);
  }
}

import 'package:edriver_updated/src/modules/user/booking/data/dto/payment_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/payment_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/repository/booking_repo.dart';

class PaymentUsecase {
  final BookingRepository _packageRepo;

  PaymentUsecase(this._packageRepo);

  Future<PaymentModel> execute(PaymentEntity entity) {
    return _packageRepo.payment(entity);
  }
}

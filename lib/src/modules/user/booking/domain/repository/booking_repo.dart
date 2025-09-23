import 'package:edriver_updated/src/modules/user/booking/data/dto/check_out_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/data/dto/get_driver_list_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/data/dto/payment_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/check_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/get_driver_list_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/payment_entity.dart';

///
/// In domain repository we write abstract layer of API to manage it from implementation layer.
///
abstract interface class BookingRepository {
  Future<GetDriverListModel> getDriverList(GetDriverListEntity entity);
  Future<CheckOutModel> checkOut(CheckOutEntity entity);
  Future<PaymentModel> payment(PaymentEntity entity);
}

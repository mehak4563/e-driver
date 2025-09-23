import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/base_api_service.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/loader_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/user/booking/data/dto/check_out_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/data/dto/get_driver_list_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/data/dto/payment_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/check_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/get_driver_list_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/payment_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/repository/booking_repo.dart';

///
///
class BookingRepositoryImpl implements BookingRepository {
  final BaseApiService _apiService;

  BookingRepositoryImpl(this._apiService);
  @override
  Future<GetDriverListModel> getDriverList(GetDriverListEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.getDriverList,
        ),
        data: entity.toJson(),
      );
      return getDriverListModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<CheckOutModel> checkOut(CheckOutEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.checkOut,
        ),
        data: entity.toJson(),
      );
      return checkOutModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<PaymentModel> payment(PaymentEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      };
      var response = await _apiService.requestPOST(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.paymentUrl,
          endpoint: ApiRoutes.payment,
        ),
        data: entity.toJson(),
      );
      return paymentModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }
}

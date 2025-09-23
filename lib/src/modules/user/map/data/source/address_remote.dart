import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/base_api_service.dart';
import 'package:edriver_updated/src/core/services/network_service/entities/loader_entity.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/confrim_address_dto.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/delete_address_dto.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/get_address_list.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/update_address_list_dto.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/confrim_address_entity.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/update_address_list_entity.dart';
import 'package:edriver_updated/src/modules/user/map/domain/repository/confrim_address_repo.dart';

///
///
class AddressesRepositoryImpl implements ConfrimAddressRepository {
  final BaseApiService _apiService;

  AddressesRepositoryImpl(this._apiService);
  @override
  Future<ConfrimAddressModel> confrimAddress(
      ConfrimAddressEntity entity) async {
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
          endpoint: ApiRoutes.confirmAddress,
        ),
        data: entity.toJson(),
      );
      return confrimAddressModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<GetAddressListModel> getAddressList() async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
      };
      var response = await _apiService.requestGET(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.getAddressList,
        ),
      );
      return getAddressListModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<UpdateAddressListModel> updateAddressList(
      UpdateAddressListEntity entity) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
      };
      var response = await _apiService.requestPUT(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: ApiRoutes.updateAddressList,
        ),
        data: entity.toJson(),
      );
      return updateAddressListModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }

  @override
  Future<DeleteAddressModel> deleteAddress(int addressId) async {
    try {
      final headers = {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${AuthHandler.ref.acessToken}',
      };
      var response = await _apiService.requestDELETE(
        headers: headers,
        apiRoute: ApiRouteEntity(
          base: ApiRoutes.baseUrl,
          endpoint: '${ApiRoutes.deleteAddress}/$addressId',
        ),
      );
      return deleteAddressModelFromJson(response);
    } catch (e) {
      appPrint('Error at repo: $e ');
      rethrow;
    }
  }
}

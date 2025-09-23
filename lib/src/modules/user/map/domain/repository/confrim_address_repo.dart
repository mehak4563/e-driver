import 'package:edriver_updated/src/modules/user/map/data/dto/confrim_address_dto.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/delete_address_dto.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/get_address_list.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/update_address_list_dto.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/confrim_address_entity.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/update_address_list_entity.dart';

///
/// In domain repository we write abstract layer of API to manage it from implementation layer.
///
abstract interface class ConfrimAddressRepository {
  Future<ConfrimAddressModel> confrimAddress(ConfrimAddressEntity entity);
  Future<GetAddressListModel> getAddressList();
  Future<UpdateAddressListModel> updateAddressList(
      UpdateAddressListEntity entity);
  Future<DeleteAddressModel> deleteAddress(int addressId);
}
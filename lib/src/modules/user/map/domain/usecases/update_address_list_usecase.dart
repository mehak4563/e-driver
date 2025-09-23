import 'package:edriver_updated/src/modules/user/map/data/dto/update_address_list_dto.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/update_address_list_entity.dart';
import 'package:edriver_updated/src/modules/user/map/domain/repository/confrim_address_repo.dart';


class UpdateAddressListUsecase {
  final ConfrimAddressRepository _confrimAddressRepo;

  UpdateAddressListUsecase(this._confrimAddressRepo);

  Future<UpdateAddressListModel> execute(UpdateAddressListEntity entity) {
    return _confrimAddressRepo.updateAddressList(entity);
  }
}

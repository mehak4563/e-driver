import 'package:edriver_updated/src/modules/user/map/data/dto/get_address_list.dart';
import 'package:edriver_updated/src/modules/user/map/domain/repository/confrim_address_repo.dart';


class GetAddressListUsecase {
  final ConfrimAddressRepository _confrimAddressRepo;

  GetAddressListUsecase(this._confrimAddressRepo);

  Future<GetAddressListModel> execute() {
    return _confrimAddressRepo.getAddressList();
  }
}

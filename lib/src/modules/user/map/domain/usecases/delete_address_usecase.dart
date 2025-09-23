import 'package:edriver_updated/src/modules/user/map/data/dto/delete_address_dto.dart';
import 'package:edriver_updated/src/modules/user/map/domain/repository/confrim_address_repo.dart';


class DeleteAddressUsecase {
  final ConfrimAddressRepository _confrimAddressRepo;

  DeleteAddressUsecase(this._confrimAddressRepo);

  Future<DeleteAddressModel> execute(int addressId) {
    return _confrimAddressRepo.deleteAddress(addressId);
  }
}

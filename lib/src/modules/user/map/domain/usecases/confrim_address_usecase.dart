import 'package:edriver_updated/src/modules/user/map/data/dto/confrim_address_dto.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/confrim_address_entity.dart';
import 'package:edriver_updated/src/modules/user/map/domain/repository/confrim_address_repo.dart';


class ConfrimAddressUsecase {
  final ConfrimAddressRepository _confrimAddressRepo;

  ConfrimAddressUsecase(this._confrimAddressRepo);

  Future<ConfrimAddressModel> execute(ConfrimAddressEntity entity) {
    return _confrimAddressRepo.confrimAddress(entity);
  }
}

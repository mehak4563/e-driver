
import 'package:edriver_updated/src/modules/user/home/data/dtos/get_single_package_dto.dart';
import 'package:edriver_updated/src/modules/user/home/domain/repository/home_repo.dart';


class GetSinglePackageUsecase {
  final HomeRepository _packageRepo;

  GetSinglePackageUsecase(this._packageRepo);

  Future<GetSinglePackagesModel> execute(int packageId) {
    return _packageRepo.getSinglePackage(packageId);
  }
}

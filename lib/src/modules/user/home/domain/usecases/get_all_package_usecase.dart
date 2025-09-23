
import 'package:edriver_updated/src/modules/user/home/data/dtos/get_all_packages.dart';
import 'package:edriver_updated/src/modules/user/home/domain/repository/home_repo.dart';


class GetAllPackageUsecase {
  final HomeRepository _packageRepo;

  GetAllPackageUsecase(this._packageRepo);

  Future<GetAllPackagesModel> execute() {
    return _packageRepo.getAllPackage();
  }
}

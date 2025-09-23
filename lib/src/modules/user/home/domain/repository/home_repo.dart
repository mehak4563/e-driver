import 'package:edriver_updated/src/modules/user/home/data/dtos/get_all_packages.dart';
import 'package:edriver_updated/src/modules/user/home/data/dtos/get_single_package_dto.dart';

///
/// In domain repository we write abstract layer of API to manage it from implementation layer.
///
abstract interface class HomeRepository {
  Future<GetAllPackagesModel> getAllPackage(); 
  Future<GetSinglePackagesModel> getSinglePackage(int packageId);
   }

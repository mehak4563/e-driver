
// import 'package:edriver/src/core/services/network_service/routes/api_routes.dart';
// import 'package:edriver/src/core/services/registry_service/di.dart';
// import 'package:edriver/src/core/utils/buffers.dart';
// import 'package:edriver/src/modules/user/home/data/dtos/get_all_packages.dart';
// import 'package:edriver/src/modules/user/home/data/dtos/get_single_package_dto.dart';
// import 'package:edriver/src/modules/user/home/domain/repository/home_repo.dart';
// import 'package:edriver/src/modules/user/home/domain/usecases/get_all_package_usecase.dart';
// import 'package:edriver/src/modules/user/home/domain/usecases/get_single_package_usecase.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// final addressProvider =
//     ChangeNotifierProvider.autoDispose((_) => AddressProvider());

// class AddressProvider extends ChangeNotifier with Buffers {

//   final GetAllPackageUsecase _getAllPackageCase =
//       GetAllPackageUsecase(locator<HomeRepository>());
  
//   final GetSinglePackageUsecase _getSinglePackageUsecase
//   =GetSinglePackageUsecase(locator<HomeRepository>());

//   GetAllPackagesModel? getAllPackageLisgData;

//   Future<void> getAllPackages() async {
//     await executeAPI(
//       apiEndPoint: ApiRoutes.getAllPackages,
//       onSuccess: () async {
//         getAllPackageLisgData = await _getAllPackageCase.execute();
//       },
//     );
//   }

//   GetSinglePackagesModel? getSinglePackagesData;
//   Future<void> getSinglePackage(int packageId)async{
//     await executeAPI(apiEndPoint: ApiRoutes.getAllPackages, 
//     onSuccess: ()async{
//       getSinglePackagesData= await _getSinglePackageUsecase.execute(packageId);

//     });
//   }
// }

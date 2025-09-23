import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/services/registry_service/di.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/core/utils/buffers.dart';
import 'package:edriver_updated/src/modules/user/home/presentation/screens/home_screen.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/confrim_address_dto.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/delete_address_dto.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/get_address_list.dart';
import 'package:edriver_updated/src/modules/user/map/data/dto/update_address_list_dto.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/confrim_address_entity.dart';
import 'package:edriver_updated/src/modules/user/map/domain/entities/update_address_list_entity.dart';
import 'package:edriver_updated/src/modules/user/map/domain/repository/confrim_address_repo.dart';
import 'package:edriver_updated/src/modules/user/map/domain/usecases/confrim_address_usecase.dart';
import 'package:edriver_updated/src/modules/user/map/domain/usecases/delete_address_usecase.dart';
import 'package:edriver_updated/src/modules/user/map/domain/usecases/get_address_list_usecase.dart';
import 'package:edriver_updated/src/modules/user/map/domain/usecases/update_address_list_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final addressProvider =
    ChangeNotifierProvider.autoDispose((_) => AddressProvider());

class AddressProvider extends ChangeNotifier with Buffers {
  bool _isDisposed = false;

  final ConfrimAddressUsecase _confrimAddressCase =
      ConfrimAddressUsecase(locator<ConfrimAddressRepository>());

  final GetAddressListUsecase _getAddressListUsecase =
      GetAddressListUsecase(locator<ConfrimAddressRepository>());

  final UpdateAddressListUsecase _updateAddressListUsecase =
      UpdateAddressListUsecase(locator<ConfrimAddressRepository>());

  final DeleteAddressUsecase _deleteAddressListUsecase =
      DeleteAddressUsecase(locator<ConfrimAddressRepository>());

  ConfrimAddressModel? confrimAddressData;

  @override
  void dispose() {
    _isDisposed = true;
    super.dispose();
  }

  @override
  void notifyListeners() {
    if (!_isDisposed) {
      super.notifyListeners();
    }
  }

  Future<void> confrimAddress(
    ConfrimAddressEntity entity, {
    required String address,
    required double latitude,
    required double longitude,
  }) async {
    try {
      await executeAPI(
        apiEndPoint: ApiRoutes.confirmAddress,
        onSuccess: () async {
          confrimAddressData = await _confrimAddressCase.execute(entity);

          if (kDebugMode) {
            print('Confirm Address Response: ${confrimAddressData!.toJson()}');
          }

          AppRouter.push(
            HomePage(
              address: address,
              latitude: latitude,
              longitude: longitude,
            ),
          );
        },
      );
    } catch (e) {
      if (kDebugMode) print('Error confirming address: $e');
      Prompts.showSnackBar('Error confirming address.');
    }
  }

  GetAddressListModel? getAddressListData;
  Future<void> getAddressList() async {
    await executeAPI(
      apiEndPoint: ApiRoutes.getAddressList,
      onSuccess: () async {
        getAddressListData = await _getAddressListUsecase.execute();
        final uniqueData = getAddressListData?.data?.toSet().toList();
        getAddressListData?.data = uniqueData;
        notifyListeners();
      },
    );
  }

  UpdateAddressListModel? updateAddressListData;
  Future<void> updateAddress(UpdateAddressListEntity entity,
      {required String address,
      required double latitude,
      required double longitude}) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.updateAddressList,
      onSuccess: () async {
        updateAddressListData = await _updateAddressListUsecase.execute(entity);

        Prompts.showSnackBar(updateAddressListData?.message ?? '');
        await getAddressList();
        AppRouter.push(
          HomePage(
            address: address,
            latitude: latitude,
            longitude: longitude,
          ),
        );
      },
    );
  }

  DeleteAddressModel? deleteAddressData;

  Future<void> deleteAddress(int addressId) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.deleteAddress,
      onSuccess: () async {
        deleteAddressData = await _deleteAddressListUsecase.execute(addressId);

        await getAddressList();

        if (!_isDisposed) {
          notifyListeners();
          Prompts.showSnackBar(deleteAddressData?.message ?? '');
        }
      },
    );
  }
}

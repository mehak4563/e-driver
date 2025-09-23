import 'package:edriver_updated/src/core/services/local_db_service/shared_preferences.dart';
import 'package:edriver_updated/src/core/services/network_service/api_service.dart';
import 'package:edriver_updated/src/core/services/network_service/base_api_service.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/modules/driver/authentication/data/source/auth_remote.dart';
import 'package:edriver_updated/src/modules/driver/authentication/domain/repository/auth_repo.dart';
import 'package:edriver_updated/src/modules/driver/profile/data/source/profile_source.dart';
import 'package:edriver_updated/src/modules/driver/profile/domain/repository/profile_repo.dart';
import 'package:edriver_updated/src/modules/user/authentication/data/sources/auth_remote.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/repositories/auth_repo.dart';
import 'package:edriver_updated/src/modules/user/booking/data/source/booking_remote.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/repository/booking_repo.dart';
import 'package:edriver_updated/src/modules/user/home/data/source/home_remote.dart';
import 'package:edriver_updated/src/modules/user/home/domain/repository/home_repo.dart';
import 'package:edriver_updated/src/modules/user/map/data/source/address_remote.dart';
import 'package:edriver_updated/src/modules/user/map/domain/repository/confrim_address_repo.dart';
import 'package:edriver_updated/src/modules/user/profile/data/source/profile_remote.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/repository/profile_repo.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart';

final locator = GetIt.instance;

setupLocator() {
  appPrint("***Setup Registry***");
  locator.registerLazySingleton<Prefs>(() => Prefs());
  locator.registerLazySingleton<Client>(() => Client());
  locator.registerLazySingleton<BaseApiService>(() => ApiService());
  locator.registerLazySingleton(
    () => const FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
      iOptions: IOSOptions.defaultOptions,
    ),
  );

  locator.registerFactory<AuthRepositoryImpl>(
      () => AuthRepositoryImpl(locator<BaseApiService>()));

  locator.registerFactory<AuthRepository>(
    () => locator<AuthRepositoryImpl>(),
  );

  locator.registerFactory<AddressesRepositoryImpl>(
      () => AddressesRepositoryImpl(locator<BaseApiService>()));

  locator.registerFactory<ConfrimAddressRepository>(
    () => locator<AddressesRepositoryImpl>(),
  );

  locator.registerFactory<HomeRepositoryImpl>(
      () => HomeRepositoryImpl(locator<BaseApiService>()));

  locator.registerFactory<HomeRepository>(
    () => locator<HomeRepositoryImpl>(),
  );

  locator.registerFactory<BookingRepositoryImpl>(
      () => BookingRepositoryImpl(locator<BaseApiService>()));

  locator.registerFactory<BookingRepository>(
    () => locator<BookingRepositoryImpl>(),
  );

  locator.registerFactory<ProfileRepositoryImpl>(
      () => ProfileRepositoryImpl(locator<BaseApiService>()));

  locator.registerFactory<ProfileRepository>(
    () => locator<ProfileRepositoryImpl>(),
  );

  locator.registerFactory<DriverAuthRepositoryImpl>(
      () => DriverAuthRepositoryImpl(locator<BaseApiService>()));

  locator.registerFactory<DriverAuthRepository>(
    () => locator<DriverAuthRepositoryImpl>(),
  );

   locator.registerFactory<DriverProfileRepositoryImpl>(
      () => DriverProfileRepositoryImpl(locator<BaseApiService>()));

  locator.registerFactory<DriverProfileRepository>(
    () => locator<DriverProfileRepositoryImpl>(),
  );
}

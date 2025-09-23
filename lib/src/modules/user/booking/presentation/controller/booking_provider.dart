import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_assets.dart';
import 'package:edriver_updated/src/core/utils/app_enums.dart';
import 'package:edriver_updated/src/modules/user/booking/data/dto/check_out_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/data/dto/get_driver_list_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/data/dto/payment_dto.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/check_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/get_driver_list_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/entities/payment_entity.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/repository/booking_repo.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/usecase/checkout_usecase.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/usecase/get_driver_list_usecase.dart';
import 'package:edriver_updated/src/modules/user/booking/domain/usecase/payment_usecase.dart';
import 'package:edriver_updated/src/modules/user/home/data/dtos/get_single_package_dto.dart';
import 'package:edriver_updated/src/modules/user/home/domain/usecases/get_single_package_usecase.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../../domain/entities/infocard_entity.dart';
import 'package:edriver_updated/src/modules/user/home/data/dtos/get_all_packages.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/services/registry_service/di.dart';
import 'package:edriver_updated/src/modules/user/home/domain/repository/home_repo.dart';
import 'package:edriver_updated/src/modules/user/home/domain/usecases/get_all_package_usecase.dart';
import 'package:edriver_updated/src/core/utils/buffers.dart';

final bookingProvider = ChangeNotifierProvider<BookingNotifier>((ref) {
  return BookingNotifier();
});

class BookingNotifier extends ChangeNotifier with Buffers {
  TextEditingController addressController = TextEditingController();
  final int platformFee = 50;

  final GetAllPackageUsecase _getAllPackageCase =
      GetAllPackageUsecase(locator<HomeRepository>());
  final GetSinglePackageUsecase _getSinglePackageUsecase =
      GetSinglePackageUsecase(locator<HomeRepository>());

  final GetDriverListPackageUsecase _getDriverListPackageUsecase =
      GetDriverListPackageUsecase(locator<BookingRepository>());

  final CheckoutUsecase _checkOutUsecase =
      CheckoutUsecase(locator<BookingRepository>());

  GetAllPackagesModel? packageData;
  GetSinglePackagesModel? getSinglePackagesData;
  GetDriverListModel? getDriverListData;

  List<InfoCardData> infoCardDataList = [];

  BookingNotifier() {
    fetchPackages();
  }

  Future<void> fetchPackages() async {
    await executeAPI(
      apiEndPoint: ApiRoutes.getAllPackages,
      onSuccess: () async {
        packageData = await _getAllPackageCase.execute();
        _updateInfoCardData();
        notifyListeners();
      },
    );
  }

  Future<void> getSinglePackage(int packageId) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.getAllPackages,
      onSuccess: () async {
        getSinglePackagesData =
            await _getSinglePackageUsecase.execute(packageId);
        notifyListeners();
      },
    );
  }

  CheckOutModel? checkOutData;
  Future<void> checkOut(CheckOutEntity entity) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.checkOut,
      onSuccess: () async {
        checkOutData = await _checkOutUsecase.execute(entity);
        notifyListeners();
      },
    );
  }

  Future<void> getDriverList(GetDriverListEntity entity) async {
    if (address == null || latitude == null || longitude == null) {
      return;
    }

    await executeAPI(
      apiEndPoint: ApiRoutes.getDriverList,
      onSuccess: () async {
        getDriverListData = await _getDriverListPackageUsecase.execute(entity);
        notifyListeners();
      },
    );
  }

  final PaymentUsecase _paymentUsecase =
      PaymentUsecase(locator<BookingRepository>());

  PaymentModel? paymentData;

  Future<PaymentModel> payment(PaymentEntity entity,
      {required double amount}) async {
    late PaymentModel model;
    await executeAPI(
      apiEndPoint: ApiRoutes.payment,
      onSuccess: () async {
        model = await _paymentUsecase.execute(entity);
        paymentData = model;
        notifyListeners();
      },
    );
    return model;
  }

  final basketId = const Uuid().v4();

  void _updateInfoCardData() {
    if (packageData?.data == null) return;

    infoCardDataList = packageData!.data!.map((package) {
      final packageType = _getPackageTypeById(package.id ?? 0);

      return InfoCardData(
        id: package.id ?? 0,
        color: _getColorForPackage(packageType),
        title: package.name ?? '',
        image: _getImageForPackage(packageType),
        value: 'Rate: ${package.rate} per ${package.calculationCriteria}',
        bookingOption: _getBookingOption(package.calculationCriteria ?? ''),
      );
    }).toList();
  }

  String _getPackageTypeById(int id) {
    switch (id) {
      case 4:
        return 'grand deal';
      case 5:
        return 'quick ride';
      case 9:
        return 'standard saver';
      case 11:
        return 'full day cozy';
      default:
        return 'custom';
    }
  }

  Color _getColorForPackage(String type) {
    switch (type) {
      case 'quick ride':
        return AppColors.peachBg;
      case 'full day cozy':
        return AppColors.secondaryPurpleLight1;
      case 'standard saver':
        return AppColors.greenBg;
      case 'grand deal':
        return AppColors.hourly;
      default:
        return AppColors.customize;
    }
  }

  String _getImageForPackage(String type) {
    switch (type) {
      case 'quick ride':
        return AppAssets.quickRide;
      case 'full day cozy':
        return AppAssets.fullDay;
      case 'standard saver':
        return AppAssets.standardSaver;
      case 'grand deal':
        return AppAssets.grandDeal;
      default:
        return AppAssets.customize;
    }
  }

  BookingOption _getBookingOption(String criteria) {
    switch (criteria.toLowerCase()) {
      case 'month':
        return BookingOption.months;
      case 'hour':
        return BookingOption.hours;
      case 'week':
        return BookingOption.weeks;
      case 'day':
        return BookingOption.days;
      default:
        return BookingOption.months;
    }
  }

  final Map<String, List<int>> optionValues = {
    'Months': List.generate(8, (index) => index + 1),
    'Hours': List.generate(6, (index) => index + 1),
    'Weeks': List.generate(3, (index) => index + 1),
    'Days': List.generate(3, (index) => index + 1),
  };

  String? selectedOption;
  int? selectedValue;
  String? address;
  double? latitude;
  double? longitude;
  int? locationId;
  InfoCardData? selectedCard;

  void setOption(String option) {
    selectedOption = option;
    notifyListeners();
  }

  void setValue(int value) {
    selectedValue = value;
    notifyListeners();
  }

  void setAddress(String address, {double? lat, double? lng, int? locationId}) {
    this.address = address;
    latitude = lat;
    longitude = lng;
    this.locationId = locationId;
    notifyListeners();
  }

  void setSelectedCard(InfoCardData card) {
    selectedCard = card;
    selectedOption = getTimeUnitForPackage();
    selectedValue = null;
    notifyListeners();
  }

  String getTimeUnitForPackage() {
    if (selectedCard == null) return 'Hours';

    switch (selectedCard!.id) {
      case 4:
        return 'Month';
      case 5:
        return 'Hours';
      case 9:
        return 'Weeks';
      case 11:
        return 'Days';
      default:
        return 'Months';
    }
  }

  List<int> getTimeOptionsForPackage() {
    if (selectedCard == null) return List.generate(8, (index) => index + 1);

    switch (selectedCard!.id) {
      case 4:
        return List.generate(3, (index) => index + 1); // 1-8 hours
      case 5:
        return List.generate(6, (index) => index + 1); // 1-6 days
      case 9:
        return List.generate(3, (index) => index + 1); // 1-3 weeks
      case 11:
        return List.generate(8, (index) => index + 1); // 1-3 months
      default:
        return List.generate(8, (index) => index + 1);
    }
  }

  int calculateTotalCost({bool includePlatformFee = true}) {
    if (getSinglePackagesData?.data == null) return 0;

    double rate =
        double.tryParse(getSinglePackagesData!.data!.rate ?? '0') ?? 0;
    int totalCost = (rate * (selectedValue ?? 0)).round();

    if (includePlatformFee) {
      totalCost += platformFee;
    }

    return totalCost;
  }

  int calculateTotalCostWithoutPlatformFee() {
    if (getSinglePackagesData?.data == null) return 0;

    double rate =
        double.tryParse(getSinglePackagesData!.data!.rate ?? '0') ?? 0;
    return (rate * (selectedValue ?? 0)).round();
  }

  String getFormattedUnit(int value, String unit) {
    if (unit == 'Months') {
      return value > 1 ? 'months' : 'months';
    } else if (unit == 'Hours') {
      return value > 1 ? 'hours' : 'hours';
    } else if (unit == 'Weeks') {
      return value > 1 ? 'weeks' : 'week';
    } else if (unit == 'Days') {
      return value > 1 ? 'days' : 'days';
    } else {
      return unit;
    }
  }

  WebViewController? controller;
  bool isLoading = true;
  String? paymentUrl;
  Map<String, dynamic>? formData;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  void setPaymentData(String paymentUrl, Map<String, dynamic> formData) {
    this.paymentUrl = paymentUrl;
    this.formData = formData;
    notifyListeners();
  }

  void clearPaymentData() {
    paymentUrl = null;
    formData = null;
    controller = null;
    isLoading = true;
    notifyListeners();
  }

  void initializeWebView(String htmlForm, Function(String) onNavigationResult) {
    final webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setLoading(true),
          onPageFinished: (_) => setLoading(false),
          onNavigationRequest: (request) {
            final url = request.url;
            if (url.contains("/payment/success")) {
              onNavigationResult("success");
              return NavigationDecision.prevent;
            } else if (url.contains("/payment/failure")) {
              onNavigationResult("failure");
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadHtmlString(htmlForm);

    controller = webController;
    isLoading = false;
    notifyListeners();
  }

  @override
  void dispose() {
    addressController.dispose();
    super.dispose();
  }
}

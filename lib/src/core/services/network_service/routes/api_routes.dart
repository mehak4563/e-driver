import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiRoutes {
  ///
  /// Serving url
  ///
  static String get baseUrl => dotenv.get('BASE_URL');
  static String get driverUrl => dotenv.get('User_Url');
  static String get paymentUrl => dotenv.get('PAYMENT_URL');

  ///
  static const String signUp = 'register';
  static const String signIn = 'login';
  static const String forgotPassword = 'forgot-password';
  static const String verifyOtp = 'verify-otp';
  static const String resetPassword = 'reset-password';
  static const String confirmAddress = 'create-address';
  static const String getAddressList = 'address/list';
  static const String updateAddressList = 'update-address';
  static const String deleteAddress = 'delete-address';
  static const String getAllPackages = 'packages';
  static const String getDriverList = 'drivers/list';
  static const String checkOut = 'checkout-details';
  static const String profile = 'user/profile';
  static const String updateProfile = 'update/basic-info';
  static const String changePassword = 'change-password';

  /// Driver Routes
  static const String basicInformation = 'register/basic-info';
  static const String cnic = 'register/cnic';
  static const String confrimRegistration = 'confirm-registration';
  static const String getRegistration = '';
  static const String phoneRegistration = 'register/phone';
  static const String postLicense = 'register/license';
  static const String getBankDetails = 'banks/list';
  static const String postBankDetails = 'register/bank';
  static const String postConfirmRegistration = 'confirm-registration';
  static const String getDriverProfile = 'user/profile';
  static const String bankDetail = 'register/bank';
  static const String updateLicense = 'update/license';
  static const String updateUserProfile = 'profile';
  static const String updateCnic = 'update/cnic';
  static const String updateBankDetails = 'update/bank';

  /// Payment Routes
  static const String payment = 'generate-payment-form';
}

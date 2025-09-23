// import 'package:pakistan_cables_mobile/src/core/utils/app_exports.dart';
// import 'package:local_auth/local_auth.dart';
//
// class BiometricService {
//   final LocalAuthentication _localAuth = LocalAuthentication();
//
//   /// Checks if any biometrics are enrolled and available on the device.
//   Future<bool> hasBiometrics() async {
//     try {
//       return await _localAuth.canCheckBiometrics;
//     } catch (e) {
//       appPrint("Error checking biometrics: $e");
//       return false;
//     }
//   }
//
//   /// Retrieves a list of biometric types available on the device.
//   Future<List<BiometricType>> getAvailableBiometrics() async {
//     try {
//       var biometrics = await _localAuth.getAvailableBiometrics();
//       appPrint("Biometrics: ${biometrics.asMap()}");
//       return biometrics;
//     } catch (e) {
//       appPrint("Error getting available biometrics: $e");
//       return <BiometricType>[];
//     }
//   }
//
//   /// Authenticates the user with biometrics or device credentials.
//   /// The `localizedReason` parameter is required to display a prompt to the user.
//   Future<bool> authenticate({required String localizedReason}) async {
//     try {
//       final bool didAuthenticate = await _localAuth.authenticate(
//         localizedReason: localizedReason,
//         options: const AuthenticationOptions(
//           biometricOnly: false,
//           useErrorDialogs: true,
//           stickyAuth: true,
//         ),
//       );
//       return didAuthenticate;
//     } catch (e) {
//       appPrint("Error during authentication: $e");
//       return false;
//     }
//   }
//
//   /// Authenticates the user using biometrics only.
//   Future<bool> authenticateWithBiometrics({required String localizedReason}) async {
//     try {
//       final bool didAuthenticate = await _localAuth.authenticate(
//         localizedReason: localizedReason,
//         options: const AuthenticationOptions(
//           biometricOnly: true,
//           useErrorDialogs: true,
//           stickyAuth: true,
//         ),
//       );
//       return didAuthenticate;
//     } catch (e) {
//       appPrint("Error during biometric authentication: $e");
//       return false;
//     }
//   }
//
//   /// Cancels the ongoing authentication.
//   Future<void> cancelAuthentication() async {
//     try {
//       await _localAuth.stopAuthentication();
//     } catch (e) {
//       appPrint("Error stopping authentication: $e");
//     }
//   }
// }

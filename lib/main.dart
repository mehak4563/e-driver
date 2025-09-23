import 'package:edriver_updated/firebase_options.dart';
import 'package:edriver_updated/src/core/services/registry_service/di.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_routers.dart';
import 'package:edriver_updated/src/modules/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env").then(
    (value) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]).then(
        (value) async {
          setupLocator();
          await Firebase.initializeApp(
            options: DefaultFirebaseOptions.currentPlatform,
          ).then(
            (value) => runApp(
              const ProviderScope(
                child: eDriver(),
              ),
            ),
          );
        },
      );
    },
  );
}

// ignore: camel_case_types
class eDriver extends StatelessWidget {
  const eDriver({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(context);
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'EDriver',
          navigatorKey: AppRouter.navKey,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: AppColors.logoColor),
            useMaterial3: true,
          ),
          home: const SplashScreen(),
          //  debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}

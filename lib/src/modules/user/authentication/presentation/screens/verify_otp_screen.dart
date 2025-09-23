import 'dart:async';

import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_exports.dart';
import 'package:edriver_updated/src/core/utils/app_extensions.dart';
import 'package:edriver_updated/src/core/utils/app_formaters.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:edriver_updated/src/core/utils/app_logger.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/verify_otp_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/controller/auth_provider.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:pinput/pinput.dart';

class OtpScreen extends StatefulWidget {
  final String email;

  const OtpScreen({super.key, required this.email});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  Timer? _timer;
  int _seconds = 90;
  bool _canResend = false;
  final verifyOtpformKey = GlobalKey<FormState>();
  final otp = TextEditingController();
  final otpFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    appPrint(AuthHandler.ref.user?.email ?? 'No email found');
    Future.delayed(const Duration(milliseconds: 300), () {
      if (otpFocusNode.canRequestFocus) {
        otpFocusNode.requestFocus();
      }
    });

    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    _timer?.cancel();
    setState(() {
      _seconds = 90;
      _canResend = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_seconds > 0) {
        setState(() {
          _seconds--;
        });
      } else {
        timer.cancel();
        setState(() {
          _canResend = true;
        });
      }
    });
  }

  String get timerText {
    int minutes = _seconds ~/ 60;
    int seconds = _seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar: const PrimaryAppBar(title: ''),
      body: SafeArea(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Form(
              key: verifyOtpformKey,
              child: Padding(
                padding: AppInsets.only(left: 16, right: 16, top: 6.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Verification Code',
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    8.ph,
                    Text(
                      'We have send the code verification to${AuthHandler.ref.user?.email}',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppColors.textFeild,
                            fontWeight: FontWeight.w400,
                          ),
                    ),
                    Text(
                      AuthHandler.ref.user?.phone ?? '',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(
                              fontWeight: FontWeight.w500, fontSize: 16.sp),
                    ),
                    36.ph,
                    Center(
                      child: Pinput(
                        focusNode: otpFocusNode,
                        defaultPinTheme: PinTheme(
                          height: 65.h,
                          width: 62,
                          textStyle: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xff000000)),
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            color: Color(0xffF2F4F7),
                          ),
                        ),
                        inputFormatters: [
                          NumberValidator(),
                        ],
                        pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                        length: 6,
                        controller: otp,
                        validator: Validator.validateOtp,
                        errorTextStyle: const TextStyle(
                          fontSize: 12,
                          color: AppColors.eventRed,
                        ),
                        onCompleted: (pin) {
                          appPrint("Entered OTP: $pin");
                        },
                      ),
                    ),
                    24.ph,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Consumer(
                          builder: (_, ref, child) {
                            return TextButton(
                              onPressed: _canResend
                                  ? () {
                                      ref.read(authProvider.notifier).verifyOtp(
                                            VerifyOtpEntity(
                                              email: widget.email,
                                            ),
                                          );
                                      startTimer();
                                    }
                                  : null,
                              child: Text(
                                'Resend Code',
                                style: TextStyle(
                                  color:
                                      _canResend ? Colors.black : Colors.grey,
                                ),
                              ),
                            );
                          },
                        ),
                        Text(
                          timerText,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.textFeild,
                          ),
                        ),
                      ],
                    ),
                    365.ph,
                    Consumer(
                      builder: (context, WidgetRef ref, Widget? child) {
                        final verifyOtp = ref.watch(authProvider);
                        return PrimaryButton(
                          loader: verifyOtp.hasLoader(ApiRoutes.verifyOtp),
                          onTap: () {
                            //  FocusScope.of(context).unfocus();

                            if (verifyOtpformKey.currentState!.validate()) {
                              verifyOtp.verifyOtp(
                                VerifyOtpEntity(
                                  otpCode: otp.text,
                                  email: widget.email,
                                ),
                              );
                              //  otpFocusNode.unfocus();
                            }
                          },
                          text: 'Verify',
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

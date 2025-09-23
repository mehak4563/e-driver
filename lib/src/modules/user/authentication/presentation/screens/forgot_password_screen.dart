import 'package:edriver_updated/src/components/custom_textfield.dart';
import 'package:edriver_updated/src/components/primary_button.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/utils/app_strings.dart';
import 'package:edriver_updated/src/core/utils/app_validators.dart';
import 'package:edriver_updated/src/modules/user/authentication/domain/entities/forgot_password_entity.dart';
import 'package:edriver_updated/src/modules/user/authentication/presentation/controller/auth_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

class ForgotPasswordPhoneModal extends ConsumerStatefulWidget {
  const ForgotPasswordPhoneModal({super.key});

  @override
  ConsumerState<ForgotPasswordPhoneModal> createState() =>
      _ForgotPasswordPhoneModalState();
}

class _ForgotPasswordPhoneModalState
    extends ConsumerState<ForgotPasswordPhoneModal> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Padding(
      padding:
          EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: FractionallySizedBox(
        heightFactor: 0.5,
        child: Form(
          key: _formKey,
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 48), // to balance the close icon
                      const Text(
                        "Reset Password",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(CupertinoIcons.multiply),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Phone Number",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                  const SizedBox(height: 6),
                  CustomTextField(
                    hint: Strings.email,
                    controller: _emailController,
                    textCapitalization: TextCapitalization.none,
                    validator: Validator.validateEmail,
                  ),
                  const SizedBox(height: 20),
                  PrimaryButton(
                    loader: auth.hasLoader(ApiRoutes.forgotPassword),
                    onTap: () async {
                      if (_formKey.currentState!.validate()) {
                        await ref
                            .read(authProvider)
                            .forgotPassword(ForgotPasswordEntity(
                              email: _emailController.text,
                            ));
                      }
                    },
                    text: "Request",
                  ),
                  const SizedBox(height: 16),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Remember your password? "),
                      Text(
                        "Login",
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

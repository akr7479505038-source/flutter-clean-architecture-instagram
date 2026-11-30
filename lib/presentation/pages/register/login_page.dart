import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:instagram/core/resources/strings_manager.dart';
import 'package:instagram/presentation/pages/register/widgets/register_widgets.dart';
import 'package:instagram/presentation/widgets/global/custom_widgets/custom_elevated_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final ValueNotifier<bool> isUserIdReady = ValueNotifier(true);
  final ValueNotifier<bool> validateEmail = ValueNotifier(false);
  final ValueNotifier<bool> validatePassword = ValueNotifier(false);

  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    isUserIdReady.dispose();
    validateEmail.dispose();
    validatePassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RegisterWidgets(
      customTextButton: loginButton(),
      emailController: emailController,
      passwordController: passwordController,
      validateEmail: validateEmail,
      validatePassword: validatePassword,
    );
  }

  Widget loginButton() {
    return ValueListenableBuilder(
      valueListenable: isUserIdReady,
      builder: (context, bool isUserIdReadyValue, child) =>
          ValueListenableBuilder(
        valueListenable: validateEmail,
        builder: (context, bool validateEmailValue, child) =>
            ValueListenableBuilder(
          valueListenable: validatePassword,
          builder: (context, bool validatePasswordValue, child) {
            final validate = validatePasswordValue && validateEmailValue;

            return CustomElevatedButton(
              isItDone: isUserIdReadyValue,
              nameOfButton: StringsManager.logIn.tr,
              blueColor: validate,
              onPressed: () async {
                if (validate) {
                  isUserIdReady.value = false;
                  await Future<void>.delayed(Duration.zero);
                  if (mounted) isUserIdReady.value = true;
                }
              },
            );
          },
        ),
      ),
    );
  }
}

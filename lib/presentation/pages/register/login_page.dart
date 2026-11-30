import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:instagram/core/functions/toast_show.dart';
import 'package:instagram/core/resources/strings_manager.dart';
import 'package:instagram/core/utility/constant.dart';
import 'package:instagram/core/utility/injector.dart';
import 'package:instagram/domain/entities/registered_user.dart';
import 'package:instagram/presentation/cubit/firebaseAuthCubit/firebase_auth_cubit.dart';
import 'package:instagram/presentation/pages/register/widgets/get_my_user_info.dart';
import 'package:instagram/presentation/pages/register/widgets/register_widgets.dart';
import 'package:instagram/presentation/widgets/global/custom_widgets/custom_elevated_button.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final ValueNotifier<bool> isToastShowed = ValueNotifier(false);
  final ValueNotifier<bool> isUserIdReady = ValueNotifier(true);
  final ValueNotifier<bool> validateEmail = ValueNotifier(false);
  final ValueNotifier<bool> validatePassword = ValueNotifier(false);

  @override
  void dispose() {
    passwordController.dispose();
    emailController.dispose();
    isToastShowed.dispose();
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
    return BlocListener<FirebaseAuthCubit, FirebaseAuthCubitState>(
      listener: (context, state) {
        if (state is CubitAuthConfirmed) {
          _openAccount(state);
        } else if (state is CubitAuthFailed && !isToastShowed.value) {
          isToastShowed.value = true;
          isUserIdReady.value = true;
          ToastShow.toastStateError(state);
        }
      },
      child: ValueListenableBuilder(
        valueListenable: isToastShowed,
        builder: (context, _, child) => ValueListenableBuilder(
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
                    if (!validate) return;
                    isUserIdReady.value = false;
                    isToastShowed.value = false;
                    await FirebaseAuthCubit.get(context).logIn(
                      RegisteredUser(
                        email: emailController.text,
                        password: passwordController.text,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openAccount(CubitAuthConfirmed state) async {
    myPersonalId = state.user.uid;
    isUserIdReady.value = true;
    if (myPersonalId.isEmpty) {
      ToastShow.toast(StringsManager.somethingWrong.tr);
      return;
    }

    final sharedPrefs = injector<SharedPreferences>();
    await sharedPrefs.setString("myPersonalId", myPersonalId);
    if (mounted) {
      Get.offAll(GetMyPersonalInfo(myPersonalId: myPersonalId));
    }
  }
}

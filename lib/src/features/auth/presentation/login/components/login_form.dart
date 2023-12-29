import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/login/controllers/login_controller.dart';
import 'package:homeasier/src/validators/app_formatter.dart';
import 'package:homeasier/src/validators/app_validator.dart';
import 'package:homeasier/src/validators/auth_validator.dart';
import 'package:homeasier/src/widgets/app_rounded_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/infrastructure/router/i_router.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/widgets/custom_icons_icons.dart';

class LoginForm extends ConsumerStatefulWidget {
  const LoginForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _LoginFormState();
}

class _LoginFormState extends ConsumerState<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String get email => _emailController.text;
  String get password => _passwordController.text;

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      await ref
          .read(loginControllerProvider.notifier)
          .login(email: email, password: password);
    }
  }

  @override
  void dispose() {
    _node.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.read(routerProvider);
    final state = ref.watch(loginControllerProvider);

    return FocusScope(
      node: _node,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            gapH16,
            AuthTextField(
              controller: _emailController,
              placeholder: 'Adresse Email'.hardcoded,
              primaryColor: AppColors.login,
              keyboardType: TextInputType.emailAddress,
              validator: (value) => EmailValidator().validate(value),
              inputFormatters: [
                ValidatorInputFormatter(validator: SpaceEscapeValidator())
              ],
              isLoading: state.isLoading,
            ),
            gapH16,
            AuthTextField(
              controller: _passwordController,
              placeholder: 'Mot de passe'.hardcoded,
              primaryColor: AppColors.login,
              validator: (value) => PasswordSignInValidator().validate(value),
              isLoading: state.isLoading,
              isPassword: true,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: AuthTextButton(
                onPressed: () => !state.isLoading
                    ? router.pushNamed(context, AppRoute.password.name)
                    : null,
                color: AppColors.login,
                text: 'Mot de passe oublié ?'.hardcoded,
              ),
            ),
            AppRoundedButton(
              onPressed: () => !state.isLoading ? _submitForm() : null,
              text: 'Envoyer'.hardcoded,
              primaryColor: AppColors.login,
              isLoading: state.isLoading,
            ),
            gapH8,
            const Divider(),
            gapH8,
            AppRoundedButton(
              onPressed: () => !state.isLoading
                  ? ref.read(loginControllerProvider.notifier).googleLogin()
                  : null,
              text: 'Google'.hardcoded,
              primaryColor: AppColors.login,
              isColorReverse: true,
              icon: CustomIcons.google,
              iconIsLeftStick: true,
              isLoading: state.isLoading,
            ),
            gapH16
          ],
        ),
      ),
    );
  }
}

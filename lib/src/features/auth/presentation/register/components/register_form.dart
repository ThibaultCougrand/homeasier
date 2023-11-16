import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/register/controllers/register_controller.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/validators/auth_formatter.dart';
import 'package:homeasier/src/validators/auth_validator.dart';

class RegisterForm extends ConsumerStatefulWidget {
  const RegisterForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _RegisterFormState();
}

class _RegisterFormState extends ConsumerState<RegisterForm> {
  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String get username => _usernameController.text;
  String get email => _emailController.text;
  String get password => _passwordController.text;

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final controller = ref.read(registerControllerProvider.notifier);
      await controller.register(
        email: email,
        password: password,
        displayName: username,
      );
      // if (success) {
      //   widget.onSignedIn?.call();
      // }
    }
  }

  // void _pseudoEditingComplete() {
  //   if (canSubmitEmail(email)) {
  //     _node.nextFocus();
  //   }
  // }

  // void _emailEditingComplete() {
  //   if (canSubmitEmail(email)) {
  //     _node.nextFocus();
  //   }
  // }

  // void _passwordEditingComplete() {
  //   if (!canSubmitEmail(email)) {
  //     _node.previousFocus();
  //     return;
  //   }
  //   _submit();
  // }

  @override
  void dispose() {
    _node.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(registerControllerProvider);

    return FocusScope(
      node: _node,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            gapH16,
            AuthTextField(
              controller: _usernameController,
              placeholder: 'Pseudo'.hardcoded,
              primaryColor: AppColors.register,
              validator: (value) => UsernameValidator().validate(value),
              inputFormatters: [ValidatorInputFormatter(validator: SpaceEscapeValidator())],
              isLoading: state.isLoading,
            ),
            gapH16,
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: Text(
                "Votre pseudo sera visible par les autres utilisateurs",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.register,
                ),
              ),
            ),
            gapH16,
            AuthTextField(
              controller: _emailController,
              placeholder: 'Adresse Email'.hardcoded,
              primaryColor: AppColors.register,
              validator: (value) => EmailValidator().validate(value),
              inputFormatters: [ValidatorInputFormatter(validator: SpaceEscapeValidator())],
              isLoading: state.isLoading,
            ),
            gapH16,
            AuthTextField(
              controller: _passwordController,
              placeholder: 'Mot de passe'.hardcoded,
              primaryColor: AppColors.register,
              validator: (value) => PasswordSignUpValidator().validate(value),
              isLoading: state.isLoading,
              isPassword: true,
            ),
            gapH16,
            AuthButton(
              onPressed: () => !state.isLoading ? _submitForm() : null,
              text: 'Envoyer'.hardcoded,
              primaryColor: AppColors.register,
              isLoading: state.isLoading,
            ),
            gapH16
          ],
        ),
      ),
    );
  }
}

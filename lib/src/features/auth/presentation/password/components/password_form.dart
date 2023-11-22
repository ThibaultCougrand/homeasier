import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/presentation/password/controllers/password_controller.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/validators/auth_formatter.dart';
import 'package:homeasier/src/validators/auth_validator.dart';
import 'package:homeasier/src/widgets/alert_dialogs.dart';
import 'package:homeasier/src/widgets/app_modal.dart';
import 'package:homeasier/src/widgets/custom_text.dart';

class PasswordForm extends ConsumerStatefulWidget {
  const PasswordForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PasswordFormState();
}

class _PasswordFormState extends ConsumerState<PasswordForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  String get email => _emailController.text;

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      await ref
          .read(passwordControllerProvider.notifier)
          .resetPassword(email: email);
      if (context.mounted && !ref.read(passwordControllerProvider).hasError) {
        showDialog(
          context: context,
          builder: (context) => CustomModal(
            buttonText: 'ok'.hardcoded,
            buttonColor: AppColors.password,
            children: [
              BodyText(
                  'Vous allez recevoir un email vous permettant de réinitialiser votre mot de passe'
                      .hardcoded),
              gapH32,
            ],
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(passwordControllerProvider);

    return Form(
      key: _formKey,
      child: Column(
        children: [
          gapH16,
          AuthTextField(
            controller: _emailController,
            placeholder: 'Adresse Email'.hardcoded,
            primaryColor: AppColors.password,
            validator: (value) => EmailValidator().validate(value),
            inputFormatters: [
              ValidatorInputFormatter(validator: SpaceEscapeValidator())
            ],
            isLoading: state.isLoading,
          ),
          gapH16,
          AuthButton(
            onPressed: () => !state.isLoading ? _submitForm() : null,
            text: 'Envoyer'.hardcoded,
            primaryColor: AppColors.password,
            isLoading: state.isLoading,
          ),
          gapH16
        ],
      ),
    );
  }
}

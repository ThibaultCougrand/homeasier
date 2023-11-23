import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:homeasier/src/constants/app_colors.dart';
import 'package:homeasier/src/constants/app_sizes.dart';
import 'package:homeasier/src/features/auth/data/i_auth_repository.dart';
import 'package:homeasier/src/features/auth/presentation/register/controllers/register_controller.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_button.dart';
import 'package:homeasier/src/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:homeasier/src/localization/string_hardcoded.dart';
import 'package:homeasier/src/validators/auth_formatter.dart';
import 'package:homeasier/src/validators/auth_validator.dart';
import 'package:homeasier/src/widgets/custom_text.dart';

class GoogleUsernameForm extends ConsumerStatefulWidget {
  const GoogleUsernameForm({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _GoogleUsernameFormState();
}

class _GoogleUsernameFormState extends ConsumerState<GoogleUsernameForm> {
  final _formKey = GlobalKey<FormState>();
  final _node = FocusScopeNode();
  final _usernameController = TextEditingController();

  String get username => _usernameController.text;

  Future<void> _submitForm(AsyncValue<void> state) async {
    if (_formKey.currentState!.validate()) {
      await ref
          .read(registerControllerProvider.notifier)
          .googleUpdateUsername(username: username, context: context);
    }
  }

  @override
  void initState() {
    _usernameController.text =
        ref.read(authRepositoryProvider).getUser()?.username ?? '';
    super.initState();
  }

  @override
  void dispose() {
    _node.dispose();
    _usernameController.dispose();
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
              inputFormatters: [
                ValidatorInputFormatter(validator: SpaceEscapeValidator())
              ],
              isLoading: state.isLoading,
            ),
            gapH16,
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 30),
              child: BodyText(
                "Votre pseudo sera visible par les autres utilisateurs",
                center: true,
                color: AppColors.register,
                size: 14,
              ),
            ),
            gapH16,
            AuthButton(
              onPressed: () => !state.isLoading ? _submitForm(state) : null,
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

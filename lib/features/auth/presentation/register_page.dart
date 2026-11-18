import 'package:fitness_tracker/app/theme/app_text_styles.dart';
import 'package:fitness_tracker/core/ui/primary_button.dart';
import 'package:fitness_tracker/core/ui/primary_text_field.dart';
import 'package:fitness_tracker/core/ui/snack_bar.dart';
import 'package:fitness_tracker/core/utils/validator.dart';
import 'package:fitness_tracker/features/auth/presentation/auth_controller.dart';
import 'package:fitness_tracker/features/auth/presentation/auth_ui_events.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  Future<void> _register() async {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final authController = ref.read(authControllerProvider.notifier);
    final authUiEvents = ref.read(authUiEventsProvider.notifier);

    try {
      await authController.register(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      TextInput.finishAutofillContext();
      authUiEvents.showRegistrationSuccess();
      if (mounted) {
        context.go('/login');
      }
    } on Exception catch (e) {
      if (mounted) {
        showAppToast(context, message: e.toString(), type: AppToastType.error);
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = ref.watch(authControllerProvider) == AuthStatus.loading;

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: "Let's get started!\nSign "),
                    TextSpan(
                      text: 'up',
                      style: AppTextStyles.screenTitleAccent,
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
                style: AppTextStyles.screenTitle,
              ),
              const SizedBox(height: 20),
              AutofillGroup(
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      PrimaryTextField(
                        hintText: 'Name',
                        obscureText: false,
                        controller: _nameController,
                        validator: ref.read(validatorProvider).validateName,
                        keyboardType: TextInputType.name,
                        autofillHints: const [AutofillHints.name],
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: 10),
                      PrimaryTextField(
                        hintText: 'Email',
                        obscureText: false,
                        controller: _emailController,
                        validator: ref.read(validatorProvider).validateEmail,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [
                          AutofillHints.newUsername,
                          AutofillHints.email,
                        ],
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: 10),
                      PrimaryTextField(
                        hintText: 'Password',
                        obscureText: true,
                        controller: _passwordController,
                        validator: ref.read(validatorProvider).validatePassword,
                        keyboardType: TextInputType.visiblePassword,
                        autofillHints: const [AutofillHints.newPassword],
                        textInputAction: TextInputAction.done,
                        onFieldSubmitted: (_) => _register(),
                      ),
                      const SizedBox(height: 10),
                      PrimaryButton(
                        text: isLoading ? 'Creating account...' : 'Sign up',
                        width: double.infinity,
                        height: 46,
                        onPressed: _register,
                        isEnabled: !isLoading,
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already registered?',
                    style: AppTextStyles.bodyPlain,
                  ),
                  const SizedBox(width: 6),
                  GestureDetector(
                    onTap: () => context.go('/login'),
                    child: const Text(
                      'Sign in',
                      style: AppTextStyles.bodyPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

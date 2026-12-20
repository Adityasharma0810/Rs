import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../l10n/l10n.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_logo.dart';
import 'demo_mobile_otp.dart';
import 'email_auth_feedback.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _mobileCtrl = TextEditingController();
  bool _loading = false;
  String? _error;
  String? _message;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _mobileCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_loading) return;
    final l10n = context.l10n;
    final email = _emailCtrl.text.trim();
    final password = _passCtrl.text;
    final mobile = demoMobileDigits(_mobileCtrl.text);
    final validationError =
        validateEmail(email, l10n) ??
        (password.runes.length < 6 ? l10n.authPasswordTooShort : null);
    if (validationError != null || mobile == null) {
      setState(() {
        _error = validationError ?? l10n.authInvalidMobile;
        _message = null;
      });
      return;
    }
    FocusScope.of(context).unfocus();
    setState(() {
      _error = null;
      _message = null;
    });
    final matched = await confirmDemoMobileOtp(
      context,
      mobile: mobile,
      action: l10n.signUp,
    );
    if (!mounted || !matched || _loading) return;
    setState(() => _loading = true);
    try {
      final hasSession = await ref
          .read(authControllerProvider.notifier)
          .signUpWithEmail(email, password);
      if (!mounted) return;
      if (hasSession) {
        context.go('/splash');
        return;
      }
      setState(() => _message = l10n.authConfirmEmail);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = emailAuthError(e, l10n));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const RaahSetuLockup(size: 40),
                  const SizedBox(height: 32),
                  Text(l10n.createAccount, style: text.headlineSmall),
                  const SizedBox(height: 8),
                  Text(
                    l10n.createAccountSubtitle,
                    style: text.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: l10n.email,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _passCtrl,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: l10n.passwordMin,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  DemoMobileField(controller: _mobileCtrl),
                  if (_error != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  if (_message != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _message!,
                      style: const TextStyle(color: AppColors.primary),
                    ),
                  ],
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _loading ? null : _submit,
                    child: _loading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(l10n.authGetOtp),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () => context.go('/login'),
                    child: Text(l10n.alreadyHaveAccount),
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

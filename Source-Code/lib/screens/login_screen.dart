import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Responsive frontend-only demonstration login screen with email/password
/// validation, password visibility toggle, and navigation callbacks.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    required this.onLoginSuccess,
    this.onCreateAccount,
    this.onForgotPassword,
    this.onBack,
  });

  final VoidCallback onLoginSuccess;
  final VoidCallback? onCreateAccount;
  final VoidCallback? onForgotPassword;
  final VoidCallback? onBack;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isSubmitting = false;
  Timer? _submitTimer;

  @override
  void dispose() {
    _submitTimer?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.isEmpty) {
      return 'Please enter your email';
    }
    if (!_emailPattern.hasMatch(trimmed)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) {
      return 'Please enter your password';
    }
    if (text.length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  void _handleSubmit() {
    if (_isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    _submitTimer = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      setState(() => _isSubmitting = false);
      widget.onLoginSuccess();
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: widget.onBack != null
          ? AppTopBar(
              title: 'Sign in',
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                tooltip: 'Back',
                onPressed: widget.onBack,
              ),
            )
          : null,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: SingleChildScrollView(
              padding: AppSpacing.screenPadding,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppCard(
                      variant: AppCardVariant.hero,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.insights_rounded, color: AppColors.white, size: 26),
                              const SizedBox(width: AppSpacing.xs),
                              Text(
                                'Salary Scope',
                                style: textTheme.titleLarge?.copyWith(color: AppColors.white),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            'Welcome back',
                            style: textTheme.headlineMedium?.copyWith(color: AppColors.white),
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            'Sign in to access your workspace and saved benchmarks.',
                            style: textTheme.bodyMedium?.copyWith(color: AppColors.textOnDarkSecondary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppTextField(
                            controller: _emailController,
                            label: 'Email',
                            hint: 'you@example.com',
                            prefixIcon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            validator: _validateEmail,
                          ),
                          const SizedBox(height: AppSpacing.md),
                          AppTextField(
                            controller: _passwordController,
                            label: 'Password',
                            hint: 'At least 6 characters',
                            prefixIcon: Icons.lock_outline_rounded,
                            obscureText: _obscurePassword,
                            textInputAction: TextInputAction.done,
                            validator: _validatePassword,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_outlined
                                    : Icons.visibility_off_outlined,
                              ),
                              tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                              onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                            ),
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          if (widget.onForgotPassword != null)
                            Align(
                              alignment: Alignment.centerRight,
                              child: AppButton(
                                label: 'Forgot password?',
                                variant: AppButtonVariant.text,
                                onPressed: widget.onForgotPassword,
                              ),
                            ),
                          const SizedBox(height: AppSpacing.md),
                          AppButton(
                            label: 'Sign in',
                            icon: Icons.login_rounded,
                            isLoading: _isSubmitting,
                            isExpanded: true,
                            onPressed: _handleSubmit,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppCard(
                      variant: AppCardVariant.accent,
                      padding: AppSpacing.compactCardPadding,
                      child: Row(
                        children: [
                          Icon(Icons.info_outline_rounded, size: 20, color: colors.secondary),
                          const SizedBox(width: AppSpacing.sm),
                          Expanded(
                            child: Text(
                              'Demo mode: enter any valid email and a 6+ character password.',
                              style: textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.onCreateAccount != null) ...[
                      const SizedBox(height: AppSpacing.sm),
                      AppButton(
                        label: 'Create an account',
                        variant: AppButtonVariant.outlined,
                        isExpanded: true,
                        onPressed: widget.onCreateAccount,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.xs),
                    AppButton(
                      label: 'Continue as guest',
                      variant: AppButtonVariant.text,
                      isExpanded: true,
                      onPressed: widget.onLoginSuccess,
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

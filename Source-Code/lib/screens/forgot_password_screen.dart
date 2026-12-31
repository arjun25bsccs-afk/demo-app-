import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../theme/theme.dart';
import '../widgets/widgets.dart';

/// Responsive frontend-only forgot-password screen with email validation
/// and a simulated confirmation state (no email or network requests).
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({
    super.key,
    this.onBack,
  });

  final VoidCallback? onBack;

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  bool _isSubmitting = false;
  bool _isSubmitted = false;
  String _submittedEmail = '';
  Timer? _submitTimer;

  @override
  void dispose() {
    _submitTimer?.cancel();
    _emailController.dispose();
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

  void _handleSubmit() {
    if (_isSubmitting) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final email = _emailController.text.trim();
    setState(() => _isSubmitting = true);
    _submitTimer = Timer(const Duration(milliseconds: 250), () {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _isSubmitted = true;
        _submittedEmail = email;
      });
    });
  }

  void _resetForm() {
    setState(() {
      _isSubmitted = false;
      _submittedEmail = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: widget.onBack != null
          ? AppTopBar(
              title: 'Reset password',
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
                          _isSubmitted ? 'Reset link preview' : 'Forgot your password?',
                          style: textTheme.headlineMedium?.copyWith(color: AppColors.white),
                        ),
                        const SizedBox(height: AppSpacing.xxs),
                        Text(
                          _isSubmitted
                              ? 'Frontend-only confirmation completed.'
                              : 'Enter your account email to preview the reset confirmation.',
                          style: textTheme.bodyMedium?.copyWith(color: AppColors.textOnDarkSecondary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (_isSubmitted)
                    _buildConfirmationCard(textTheme, colors)
                  else
                    _buildFormCard(textTheme, colors),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFormCard(TextTheme textTheme, ColorScheme colors) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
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
                  textInputAction: TextInputAction.done,
                  validator: _validateEmail,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppButton(
                  label: 'Send reset link',
                  icon: Icons.mark_email_read_outlined,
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
                    'Demo mode: no emails are sent and no server connection is made.',
                    style: textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfirmationCard(TextTheme textTheme, ColorScheme colors) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.check_circle_outline_rounded, color: AppColors.success, size: 28),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text('Check your inbox (demo)', style: textTheme.titleLarge),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'A password reset request was simulated for $_submittedEmail. No email was sent.',
            style: textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (widget.onBack != null) ...[
            AppButton(
              label: 'Back to sign in',
              isExpanded: true,
              onPressed: widget.onBack,
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
          AppButton(
            label: 'Use a different email',
            variant: AppButtonVariant.outlined,
            isExpanded: true,
            onPressed: _resetForm,
          ),
        ],
      ),
    );
  }
}

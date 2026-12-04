import 'package:re_view_front/features/auth/presentation/auth_validation_messages.dart';
import 'package:re_view_front/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';
import 'package:re_view_front/features/auth/domain/entities/oauth_provider.dart';
import 'package:re_view_front/shared/extensions/context_extensions.dart';
import 'package:re_view_front/shared/widgets/app_button.dart';
import 'package:re_view_front/shared/widgets/app_text_field.dart';

class LoginCard extends StatelessWidget {
  const LoginCard({
    required this.emailController,
    required this.passwordController,
    required this.rememberMe,
    required this.obscurePassword,
    this.emailError,
    this.passwordError,
    this.failureMessage,
    this.isLoading = false,
    required this.onRememberChanged,
    required this.onPasswordVisibilityPressed,
    required this.onLoginPressed,
    required this.onOAuthPressed,
    required this.onSignupPressed,
    this.onForgotPasswordPressed,
    super.key,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool rememberMe;
  final bool obscurePassword;
  final String? emailError;
  final String? passwordError;
  final String? failureMessage;
  final bool isLoading;
  final ValueChanged<bool> onRememberChanged;
  final VoidCallback onPasswordVisibilityPressed;
  final VoidCallback? onLoginPressed;
  final ValueChanged<OAuthProvider>? onOAuthPressed;
  final VoidCallback onSignupPressed;
  final VoidCallback? onForgotPasswordPressed;

  void _showAccountHelp(BuildContext context) => showDialog<void>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(AppLocalizations.of(context).authAccountHelp),
      content: Text(AppLocalizations.of(context).authAccountHelpBody),
      actions: [
        if (onForgotPasswordPressed != null)
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              onForgotPasswordPressed!();
            },
            child: Text(AppLocalizations.of(context).authForgotPassword),
          ),
        TextButton(
          onPressed: () {
            Navigator.of(dialogContext).pop();
            onSignupPressed();
          },
          child: Text(AppLocalizations.of(context).authSignup),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(),
          child: Text(AppLocalizations.of(context).authClose),
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 480),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: AppColors.border),
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 42,
              offset: Offset(0, 24),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(context.isMobile ? AppSpacing.lg : 34),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Welcome back',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                AppLocalizations.of(context).authLogin,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                AppLocalizations.of(context).authLoginDescription,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.55,
                ),
              ),
              SizedBox(height: context.isMobile ? AppSpacing.lg : 30),
              AppTextField(
                variant: AppTextFieldVariant.auth,
                controller: emailController,
                labelText: AppLocalizations.of(context).authEmail,
                hintText: AppLocalizations.of(context).authEmailHint,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                prefixIcon: const Icon(Icons.mail_outline),
                errorText: localizedAuthValidationError(context, emailError),
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                variant: AppTextFieldVariant.auth,
                controller: passwordController,
                labelText: AppLocalizations.of(context).authPassword,
                hintText: AppLocalizations.of(context).authPasswordHint,
                obscureText: obscurePassword,
                textInputAction: TextInputAction.done,
                prefixIcon: const Icon(Icons.lock_outline),
                errorText: localizedAuthValidationError(context, passwordError),
                labelAction: TextButton(
                  onPressed: onForgotPasswordPressed,
                  child: Text(AppLocalizations.of(context).authForgotPassword),
                ),
                onFieldSubmitted: onLoginPressed == null
                    ? null
                    : (_) => onLoginPressed!(),
                suffixIcon: TextButton(
                  onPressed: onPasswordVisibilityPressed,
                  child: Text(
                    obscurePassword
                        ? AppLocalizations.of(context).authShow
                        : AppLocalizations.of(context).authHide,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              if (failureMessage != null) ...[
                _LoginFailureMessage(message: failureMessage!),
                const SizedBox(height: AppSpacing.md),
              ],
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Checkbox(
                        value: rememberMe,
                        onChanged: isLoading
                            ? null
                            : (value) => onRememberChanged(value ?? false),
                      ),
                      Flexible(
                        child: Text(
                          AppLocalizations.of(context).authRememberMe,
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(
                                color: AppColors.textSecondary,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: isLoading
                        ? null
                        : () => _showAccountHelp(context),
                    child: Text(AppLocalizations.of(context).authAccountHelp),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              AppButton(
                label: AppLocalizations.of(context).authLogin,
                onPressed: onLoginPressed,
                isLoading: isLoading,
                variant: AppButtonVariant.authPrimary,
                isExpanded: true,
              ),
              const SizedBox(height: AppSpacing.xl),
              _DividerLabel(label: AppLocalizations.of(context).authOr),
              const SizedBox(height: AppSpacing.xl),
              _SocialLoginButton(
                label: AppLocalizations.of(context).authContinueNaver,
                mark: 'N',
                onPressed: onOAuthPressed == null
                    ? null
                    : () => onOAuthPressed!(OAuthProvider.naver),
              ),
              const SizedBox(height: AppSpacing.sm),
              _SocialLoginButton(
                label: AppLocalizations.of(context).authContinueGoogle,
                mark: 'G',
                onPressed: onOAuthPressed == null
                    ? null
                    : () => onOAuthPressed!(OAuthProvider.google),
              ),
              const SizedBox(height: AppSpacing.xl),
              const _PrivacyNotice(),
              const SizedBox(height: AppSpacing.xl),
              const Divider(height: 1),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    AppLocalizations.of(context).authNoAccount,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  TextButton(
                    onPressed: onSignupPressed,
                    child: Text(AppLocalizations.of(context).authSignupAction),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoginFailureMessage extends StatelessWidget {
  const _LoginFailureMessage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.errorSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.errorBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.error_outline, color: AppColors.error, size: 20),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                message,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.error,
                  fontWeight: FontWeight.w700,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DividerLabel extends StatelessWidget {
  const _DividerLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppColors.textTertiary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

class _SocialLoginButton extends StatelessWidget {
  const _SocialLoginButton({
    required this.label,
    required this.mark,
    required this.onPressed,
  });

  final String label;
  final String mark;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        side: const BorderSide(color: AppColors.border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 24,
            height: 24,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: AppRadius.small,
            ),
            child: Text(
              mark,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}

class _PrivacyNotice extends StatelessWidget {
  const _PrivacyNotice();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: AppRadius.large,
        border: Border.all(color: AppColors.noticeBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 24,
              height: 24,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Icon(
                Icons.check,
                size: 16,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Text(
                AppLocalizations.of(context).authPrivacyNotice,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

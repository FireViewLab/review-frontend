import 'package:flutter/material.dart';
import 'package:re_view_front/app/theme/app_colors.dart';
import 'package:re_view_front/app/theme/app_spacing.dart';

enum AppTextFieldVariant { standard, auth }

class AppTextField extends StatelessWidget {
  const AppTextField({
    required this.labelText,
    this.variant = AppTextFieldVariant.standard,
    this.controller,
    this.focusNode,
    this.autofillHints,
    this.labelAction,
    this.errorText,
    this.helperText,
    this.hintText,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.autovalidateMode,
    this.enabled,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.autofocus = false,
    this.textCapitalization = TextCapitalization.none,
    super.key,
  });

  final String labelText;
  final AppTextFieldVariant variant;
  final FocusNode? focusNode;
  final Iterable<String>? autofillHints;
  final Widget? labelAction;
  final String? errorText;
  final String? helperText;
  final TextEditingController? controller;
  final String? hintText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final AutovalidateMode? autovalidateMode;
  final bool? enabled;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLines;
  final bool autofocus;
  final TextCapitalization textCapitalization;

  @override
  Widget build(BuildContext context) {
    final auth = variant == AppTextFieldVariant.auth;
    final decoration = InputDecoration(
      labelText: auth ? null : labelText,
      hintText: hintText,
      errorText: errorText,
      helperText: auth ? null : helperText,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
    );
    final field = TextFormField(
      controller: controller,
      focusNode: focusNode,
      autofillHints: autofillHints ?? (auth ? const <String>[] : null),
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscureText,
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      autovalidateMode: autovalidateMode,
      enabled: enabled,
      maxLines: obscureText ? 1 : maxLines,
      autofocus: autofocus,
      textCapitalization: textCapitalization,
      decoration: auth
          ? decoration.copyWith(
              filled: true,
              fillColor: AppColors.surface,
              contentPadding: const EdgeInsets.all(AppSpacing.md),
              border: _authBorder,
              enabledBorder: _authBorder,
              focusedBorder: _authBorder.copyWith(
                borderSide: const BorderSide(
                  color: AppColors.primary,
                  width: 1.4,
                ),
              ),
              errorMaxLines: 4,
            )
          : decoration,
    );
    if (!auth) return field;

    final theme = Theme.of(context).textTheme;
    final label = Text(
      labelText,
      style: theme.labelLarge?.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w800,
      ),
    );
    final action = labelAction;
    final helper = helperText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (action == null)
          label
        else
          SizedBox(
            width: double.infinity,
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [label, action],
            ),
          ),
        const SizedBox(height: AppSpacing.xs),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: field,
        ),
        if (helper != null) ...[
          const SizedBox(height: AppSpacing.xs),
          Text(
            helper,
            style: theme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
              height: 1.45,
            ),
          ),
        ],
      ],
    );
  }

  static const _authBorder = OutlineInputBorder(
    borderRadius: AppRadius.large,
    borderSide: BorderSide(color: AppColors.border),
  );
}

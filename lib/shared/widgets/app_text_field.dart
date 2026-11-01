import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/l10n_x.dart';
import 'field_message.dart';

/// حقل نص بإطار وتسمية على الحد (زي التصميم). الشكل نفسه جاي من الثيم.
/// الخطأ: حد أحمر + أيقونة في آخر الحقل + رسالة بأيقونة تحته. المساعدة: نص رمادي تحته.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.focusNode,
    this.hint,
    this.helper,
    this.errorText,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.inputFormatters,
    this.maxLength,
    this.maxLines = 1,
    this.enabled = true,
    this.obscureText = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.autofocus = false,
    this.ltr = false,
    this.suffix,
    this.onChanged,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hint;
  final String? helper;
  final String? errorText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final int? maxLength;
  final int? maxLines;
  final bool enabled;
  final bool obscureText;
  final bool autocorrect;
  final bool enableSuggestions;
  final bool autofocus;

  /// للمحتوى اللاتيني (إيميل، موبايل، كلمة مرور): الكتابة من الشمال لليمين
  /// والمحاذاة تفضل لليمين في الواجهة العربية زي التصميم.
  final bool ltr;

  /// أيقونة/زرار في آخر الحقل (مثلًا عين إظهار كلمة المرور).
  final Widget? suffix;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  bool get _hasError => errorText != null && errorText!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return TextField(
      controller: controller,
      focusNode: focusNode,
      enabled: enabled,
      obscureText: obscureText,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      autofocus: autofocus,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      inputFormatters: inputFormatters,
      maxLength: maxLength,
      maxLines: maxLines,
      textDirection: ltr ? TextDirection.ltr : null,
      textAlign: (ltr && isRtl) ? TextAlign.right : TextAlign.start,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        hintText: hint,
        counterText: '',
        helper: helper == null ? null : FieldMessage.helper(helper!),
        error: _hasError ? FieldMessage.error(errorText!) : null,
        suffixIcon: _buildSuffix(scheme),
      ),
    );
  }

  Widget? _buildSuffix(ColorScheme scheme) {
    final extra = suffix;
    if (!_hasError) return extra;

    final errorIcon = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Icon(Icons.error_outline_rounded, color: scheme.error),
    );
    if (extra == null) return errorIcon;

    return Row(mainAxisSize: MainAxisSize.min, children: [errorIcon, extra]);
  }
}

/// حقل كلمة المرور: عين لإظهار/إخفاء النص (العين المشطوبة = مخفية، زي التصميم).
class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.label,
    this.controller,
    this.focusNode,
    this.hint,
    this.helper,
    this.errorText,
    this.textInputAction,
    this.autofillHints,
    this.enabled = true,
    this.onChanged,
    this.onSubmitted,
  });

  final String label;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hint;
  final String? helper;
  final String? errorText;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final bool enabled;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: widget.label,
      controller: widget.controller,
      focusNode: widget.focusNode,
      hint: widget.hint,
      helper: widget.helper,
      errorText: widget.errorText,
      enabled: widget.enabled,
      obscureText: !_visible,
      autocorrect: false,
      enableSuggestions: false,
      ltr: true,
      keyboardType: TextInputType.visiblePassword,
      textInputAction: widget.textInputAction,
      autofillHints: widget.autofillHints,
      onChanged: widget.onChanged,
      onSubmitted: widget.onSubmitted,
      suffix: IconButton(
        tooltip: _visible ? context.l10n.hidePassword : context.l10n.showPassword,
        onPressed: () => setState(() => _visible = !_visible),
        icon: Icon(
          _visible ? Icons.visibility_rounded : Icons.visibility_off_rounded,
        ),
      ),
    );
  }
}
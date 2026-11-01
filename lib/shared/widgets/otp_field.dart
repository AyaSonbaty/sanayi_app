import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/validation/western_digits.dart';

/// خانات كود التأكيد (6 خانات 48×56). الشغل الحقيقي في حقل نص واحد مخفي بيستقبل الكتابة
/// واللصق والـ autofill، والخانات مجرد رسم فوقه. الأرقام من الشمال لليمين دايمًا.
class OtpField extends StatefulWidget {
  const OtpField({
    super.key,
    required this.controller,
    this.length = 6,
    this.hasError = false,
    this.enabled = true,
    this.autofocus = false,
    this.onChanged,
    this.onCompleted,
  });

  final TextEditingController controller;
  final int length;
  final bool hasError;
  final bool enabled;
  final bool autofocus;
  final ValueChanged<String>? onChanged;

  /// بيتنادى لما المستخدم يكمّل كل الخانات (مش لما نمسحها بالكود).
  final ValueChanged<String>? onCompleted;

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_rebuild);
    _focusNode.addListener(_rebuild);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_rebuild);
    _focusNode.dispose();
    super.dispose();
  }

  void _rebuild() {
    if (mounted) setState(() {});
  }

  void _handleChanged(String value) {
    widget.onChanged?.call(value);
    if (value.length == widget.length) widget.onCompleted?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.controller.text;
    final focused = _focusNode.hasFocus && widget.enabled;
    final activeIndex =
        text.length < widget.length ? text.length : widget.length - 1;

    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = AppSpacing.s1;
        final cellWidth =
            ((constraints.maxWidth - gap * (widget.length - 1)) / widget.length)
                .clamp(36.0, 48.0)
                .toDouble();

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.enabled ? _focusNode.requestFocus : null,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Directionality(
                textDirection: TextDirection.ltr,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var i = 0; i < widget.length; i++) ...[
                      if (i > 0) const SizedBox(width: gap),
                      _Cell(
                        width: cellWidth,
                        character: i < text.length ? text[i] : '',
                        active: focused && i == activeIndex,
                        hasError: widget.hasError,
                        enabled: widget.enabled,
                      ),
                    ],
                  ],
                ),
              ),
              Positioned.fill(
                child: Opacity(
                  opacity: 0,
                  child: TextField(
                    controller: widget.controller,
                    focusNode: _focusNode,
                    enabled: widget.enabled,
                    autofocus: widget.autofocus,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    textDirection: TextDirection.ltr,
                    autofillHints: const [AutofillHints.oneTimeCode],
                    enableInteractiveSelection: false,
                    showCursor: false,
                    decoration: const InputDecoration.collapsed(hintText: ''),
                    inputFormatters: [
                      const WesternDigitsFormatter(),
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(widget.length),
                    ],
                    onChanged: _handleChanged,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({
    required this.width,
    required this.character,
    required this.active,
    required this.hasError,
    required this.enabled,
  });

  final double width;
  final String character;
  final bool active;
  final bool hasError;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final borderColor = hasError
        ? scheme.error
        : active
            ? scheme.primary
            : scheme.outline;

    return Container(
      width: width,
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: enabled ? scheme.surface : scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(
          color: borderColor,
          width: (active || hasError) ? 2 : 1,
        ),
      ),
      child: Text(
        character,
        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: hasError ? scheme.error : scheme.onSurface,
            ),
      ),
    );
  }
}
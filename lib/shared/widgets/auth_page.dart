import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_tokens.dart';
/// هيكل شاشات المصادقة: شريط عنوان بسهم رجوع، ومحتوى بيتمرّر، وهوامش 20.
/// [bottom] (اختياري): أزرار ثابتة أسفل الشاشة برا منطقة التمرير.
class AuthPage extends StatelessWidget {
  const AuthPage({
    super.key,
    required this.title,
    required this.backFallback,
    required this.children,
    this.bottom,
  });

  final String title;

  /// لو مفيش شاشة نرجعلها بنروح للمسار ده.
  final String backFallback;
  final List<Widget> children;
  final Widget? bottom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        leading: BackButton(
          onPressed: () =>
              context.canPop() ? context.pop() : context.go(backFallback),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.formPadding,
                  AppSpacing.s1,
                  AppSpacing.formPadding,
                  AppSpacing.s4,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ),
            if (bottom != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.formPadding,
                  AppSpacing.s1,
                  AppSpacing.formPadding,
                  AppSpacing.s2,
                ),
                child: bottom,
              ),
          ],
        ),
      ),
    );
  }
}




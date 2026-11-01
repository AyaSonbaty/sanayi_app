import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../auth/application/session_provider.dart';
import '../../auth/data/auth_repository.dart';

/// مؤقتة: بتعرض مين مسجّل وبتسيب تسجّلي خروج. هتتبدل بالرئيسية الحقيقية (العميل) وتسجيل الصنايعي.
class SignedInPlaceholder extends ConsumerWidget {
  const SignedInPlaceholder({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.appName)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.s3),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (user != null) ...[
                Text(user.fullName, style: theme.textTheme.headlineSmall),
                const SizedBox(height: AppSpacing.s1),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(user.email, style: theme.textTheme.bodyMedium),
                ),
                const SizedBox(height: AppSpacing.half),
                Text(user.role.apiName, style: theme.textTheme.labelLarge),
              ],
              const SizedBox(height: AppSpacing.s3),
              Text(
                'الشاشة دي مؤقتة، وهتتبدل بالشاشات الحقيقية في المراحل الجاية.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.s3),
              OutlinedButton(
                onPressed: () => ref.read(authRepositoryProvider).logout(),
                child: Text(context.l10n.logoutButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
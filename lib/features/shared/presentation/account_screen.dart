import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../auth/application/session_provider.dart';
import '../../auth/data/auth_repository.dart';

/// «حسابي» المؤقتة للصنايعي والأدمن: الاسم والإيميل والدور وتسجيل الخروج.
/// شاشة الحساب الكاملة (تعديل البيانات وكلمة المرور واللغة) في المرحلة 4.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final user = ref.watch(currentUserProvider);

    final roleLabel = switch (user?.role) {
      UserRole.worker => l10n.accRoleWorker,
      UserRole.admin => l10n.accRoleAdmin,
      UserRole.customer => l10n.accRoleCustomer,
      null => '',
    };

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wkNavAccount)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          if (user != null)
            OutlinedCard(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: scheme.primaryContainer,
                    child: Text(
                      initialOf(user.fullName),
                      style: theme.textTheme.titleLarge
                          ?.copyWith(color: scheme.onPrimaryContainer),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s2),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.fullName, style: theme.textTheme.titleMedium),
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Text(
                            user.email,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                        Text(roleLabel, style: theme.textTheme.labelLarge),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: AppSpacing.s3),
          BusyButton(
            label: l10n.logoutButton,
            style: BusyButtonStyle.outlined,
            onPressed: () => ref.read(authRepositoryProvider).logout(),
          ),
        ],
      ),
    );
  }
}

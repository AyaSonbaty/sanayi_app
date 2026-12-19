import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/verification_chip.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../auth/application/session_provider.dart';
import '../../auth/data/auth_repository.dart';
import '../../booking/presentation/booking_sheets.dart';
import '../../catalog/data/catalog_repository.dart';
import '../../worker/application/worker_providers.dart';
import '../../worker/domain/worker_models.dart' show VerificationStatus;

/// «حسابي» للأدوار التلاتة. نفس الشاشة بصفوف مختلفة حسب الدور:
/// العميل: تعديل البيانات واللغة وكلمة المرور والإشعارات. الصنايعي: + حالة التوثيق،
/// و«تعديل ملف العمل» بعد الموافقة. الأدمن: اللغة وكلمة المرور بس.
/// الكل: الشروط والخصوصية وتسجيل الخروج بتأكيد. العميل والصنايعي: حذف الحساب.
class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      // لحظة الخروج: الراوتر على وشك يشيلنا من الشاشة.
      return Scaffold(appBar: AppBar(title: Text(l10n.wkNavAccount)));
    }

    final role = user.role;
    final isWorker = role == UserRole.worker;
    final isAdmin = role == UserRole.admin;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final worker = isWorker ? ref.watch(workerProfileProvider).data : null;
    final catalog = isWorker ? ref.watch(catalogProvider).data : null;

    // «سباكة، كهرباء · دمياط الجديدة» تحت اسم الصنايعي.
    String? workerLine;
    if (worker != null && catalog != null) {
      final categories = [
        for (final id in worker.categoryIds)
          if (catalog.categoryById(id) != null)
            catalog.categoryById(id)!.name(arabic: arabic),
      ].join(arabic ? '، ' : ', ');
      final area = worker.areaIds.isEmpty
          ? null
          : catalog.areaById(worker.areaIds.first)?.name(arabic: arabic);
      final line = [categories, area ?? '']
          .where((part) => part.isNotEmpty)
          .join(' · ');
      if (line.isNotEmpty) workerLine = line;
    }

    final languageName = arabic ? 'العربية' : 'English';

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wkNavAccount)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          OutlinedCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: scheme.primaryContainer,
                  child: Icon(
                    isAdmin
                        ? Icons.admin_panel_settings_outlined
                        : Icons.person_outline_rounded,
                    size: 30,
                    color: scheme.onPrimaryContainer,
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
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                      ),
                      if (workerLine != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            workerLine,
                            style: theme.textTheme.bodySmall
                                ?.copyWith(color: scheme.onSurfaceVariant),
                          ),
                        ),
                      if (worker != null) ...[
                        const SizedBox(height: AppSpacing.s1),
                        VerificationChip(
                          status: worker.status,
                          label: verificationLabel(l10n, worker.status),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s2),
          _Group(
            children: [
              if (isWorker)
                _NavTile(
                  icon: Icons.verified_user_outlined,
                  title: l10n.accVerificationRow,
                  value: worker == null
                      ? null
                      : verificationLabel(l10n, worker.status),
                  onTap: () => context.push(AppRoutes.workerVerification),
                ),
              if (!isAdmin)
                _NavTile(
                  icon: Icons.edit_outlined,
                  title: l10n.accEditData,
                  onTap: () => context.push(AppRoutes.accountEdit(role)),
                ),
              if (isWorker && worker?.status == VerificationStatus.approved)
                _NavTile(
                  icon: Icons.handyman_outlined,
                  title: l10n.accEditWorkProfile,
                  onTap: () => context.push(AppRoutes.workerProfileEdit),
                ),
              _NavTile(
                icon: Icons.language_rounded,
                title: l10n.accLanguage,
                value: languageName,
                onTap: () => context.push(AppRoutes.accountLanguage(role)),
              ),
              _NavTile(
                icon: Icons.lock_outline_rounded,
                title: l10n.accChangePassword,
                onTap: () => context.push(AppRoutes.accountPassword(role)),
              ),
              _NavTile(
                icon: Icons.description_outlined,
                title: l10n.accTermsRow,
                onTap: () => context.push(AppRoutes.terms),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s2),
          _Group(
            children: [
              ListTile(
                leading: Icon(Icons.logout_rounded, color: scheme.error),
                title: Text(
                  l10n.logoutButton,
                  style: theme.textTheme.bodyLarge?.copyWith(color: scheme.error),
                ),
                onTap: () => _logout(context, ref),
              ),
              if (!isAdmin)
                ListTile(
                  leading: Icon(Icons.delete_forever_outlined, color: scheme.error),
                  title: Text(
                    l10n.accDeleteRow,
                    style:
                        theme.textTheme.bodyLarge?.copyWith(color: scheme.error),
                  ),
                  onTap: () => context.push(AppRoutes.accountDelete(role)),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final confirmed = await showConfirmDialog(
      context,
      title: l10n.accLogoutTitle,
      body: l10n.accLogoutBody,
      confirmLabel: l10n.logoutButton,
      cancelLabel: l10n.accLogoutCancel,
    );
    if (!confirmed) return;
    await ref.read(authRepositoryProvider).logout();
  }
}

/// مجموعة صفوف في كارت بحدود خفيفة وخطوط فاصلة بينها.
class _Group extends StatelessWidget {
  const _Group({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: scheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) Divider(height: 1, color: scheme.outlineVariant),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// صف بأيقونة وعنوان وقيمة صغيرة وسهم.
class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.value,
  });

  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (value != null)
            Text(
              value!,
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: scheme.onSurfaceVariant),
            ),
          const SizedBox(width: AppSpacing.half),
          Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
        ],
      ),
      onTap: onTap,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import 'legal_content.dart';

/// «الشروط وسياسة الخصوصية» في تبويبين. مفتوحة للجميع (قبل الدخول وبعده):
/// من مربع الموافقة في التسجيل، ومن صف «الشروط والخصوصية» في «حسابي».
/// `?tab=privacy` بيفتح تبويب الخصوصية.
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key, this.initialTab});

  final String? initialTab;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    return DefaultTabController(
      length: 2,
      initialIndex: initialTab == 'privacy' ? 1 : 0,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.legalTitle),
          leading: BackButton(
            onPressed: () =>
                context.canPop() ? context.pop() : context.go(AppRoutes.welcome),
          ),
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.legalTabTerms),
              Tab(text: l10n.legalTabPrivacy),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _LegalList(
              sections: termsSections(arabic: arabic),
              updated: arabic ? legalUpdatedAr : legalUpdatedEn,
            ),
            _LegalList(
              sections: privacySections(arabic: arabic),
              updated: arabic ? legalUpdatedAr : legalUpdatedEn,
            ),
          ],
        ),
      ),
    );
  }
}

class _LegalList extends StatelessWidget {
  const _LegalList({required this.sections, required this.updated});

  final List<LegalSection> sections;
  final String updated;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.formPadding),
      children: [
        Text(
          updated,
          style: theme.textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: AppSpacing.s2),
        for (final section in sections) ...[
          Text(section.title, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.s1),
          for (final paragraph in section.paragraphs)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s1),
              child: Text(paragraph, style: theme.textTheme.bodyMedium),
            ),
          const SizedBox(height: AppSpacing.s2),
        ],
      ],
    );
  }
}

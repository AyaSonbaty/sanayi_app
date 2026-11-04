import 'package:flutter/material.dart';

import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/verification_chip.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../worker/domain/worker_models.dart';
import '../domain/admin_models.dart';

/// سطر ملف في طابور التوثيق (وفي «بانتظار المراجعة» بلوحة الأدمن).
class AdminQueueTile extends StatelessWidget {
  const AdminQueueTile({super.key, required this.item, required this.onTap});

  final AdminQueueItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final arabic = Localizations.localeOf(context).languageCode == 'ar';

    final when = switch (item.status) {
      VerificationStatus.underReview =>
        l10n.adWhenSubmitted(relativeDay(l10n, item.submittedAt)),
      VerificationStatus.needsCorrection =>
        l10n.adWhenCorrection(relativeDay(l10n, item.reviewedAt)),
      VerificationStatus.approved =>
        l10n.adWhenApproved(relativeDay(l10n, item.reviewedAt)),
      VerificationStatus.rejected =>
        l10n.adWhenRejected(relativeDay(l10n, item.reviewedAt)),
      VerificationStatus.draft => '',
    };

    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: OutlinedCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      item.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.s1),
                  VerificationChip(
                    status: item.status,
                    label: verificationLabel(l10n, item.status),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.half),
              Text(
                item.summary(arabic: arabic),
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: AppSpacing.half),
              Text(
                when,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: scheme.onSurfaceVariant, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

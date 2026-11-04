import 'package:flutter/material.dart';

import '../../core/theme/app_tokens.dart';
import '../../core/theme/status_colors.dart';
import '../../features/worker/domain/worker_models.dart';
import '../../l10n/app_localizations.dart';

/// ألوان وأيقونة ونص كل حالة توثيق (الحالة = لون + أيقونة + نص، مش لون لوحده).
StatusColor verificationColor(BuildContext context, VerificationStatus status) {
  final colors = Theme.of(context).statusColors;
  return switch (status) {
    VerificationStatus.draft => colors.cancelled,
    VerificationStatus.underReview => colors.inProgress,
    VerificationStatus.approved => colors.accepted,
    VerificationStatus.needsCorrection => colors.pending,
    VerificationStatus.rejected => colors.rejected,
  };
}

IconData verificationIcon(VerificationStatus status) => switch (status) {
      VerificationStatus.draft => Icons.drafts_outlined,
      VerificationStatus.underReview => Icons.hourglass_top_rounded,
      VerificationStatus.approved => Icons.verified_rounded,
      VerificationStatus.needsCorrection => Icons.edit_note_rounded,
      VerificationStatus.rejected => Icons.cancel_rounded,
    };

String verificationLabel(AppLocalizations l10n, VerificationStatus status) =>
    switch (status) {
      VerificationStatus.draft => l10n.vsChipDraft,
      VerificationStatus.underReview => l10n.vsChipUnderReview,
      VerificationStatus.approved => l10n.vsChipApproved,
      VerificationStatus.needsCorrection => l10n.vsChipNeedsCorrection,
      VerificationStatus.rejected => l10n.vsChipRejected,
    };

class VerificationChip extends StatelessWidget {
  const VerificationChip({super.key, required this.status, required this.label});

  final VerificationStatus status;
  final String label;

  @override
  Widget build(BuildContext context) {
    final color = verificationColor(context, status);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s1 + AppSpacing.half,
        vertical: AppSpacing.half + 2,
      ),
      decoration: BoxDecoration(
        color: color.background,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(verificationIcon(status), size: 16, color: color.foreground),
          const SizedBox(width: AppSpacing.half + 2),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: color.foreground,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

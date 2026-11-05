import 'package:flutter/material.dart';

import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/rating_stars.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../domain/discovery_models.dart';

/// تقييم واحد: «أحمد ج. · قبل 3 أيام» والنجوم والتعليق (لو فيه).
class ReviewTile extends StatelessWidget {
  const ReviewTile({super.key, required this.review});

  final WorkerReview review;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final comment = (review.comment ?? '').trim();

    return OutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${review.customerName} · ${relativeDay(l10n, review.createdAt)}',
                  style: theme.textTheme.titleSmall,
                ),
              ),
              RatingStars(rating: review.rating.toDouble(), size: 16),
            ],
          ),
          if (comment.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.s1),
            Text(comment, style: theme.textTheme.bodyMedium?.copyWith(height: 1.5)),
          ],
        ],
      ),
    );
  }
}

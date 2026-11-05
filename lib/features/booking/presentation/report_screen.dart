import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/booking_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../data/booking_repository.dart';

/// الإبلاغ عن مشكلة أثناء التنفيذ (للعميل وللصنايعي). بترجّع true لو البلاغ اتبعت.
/// الرسالة اللي بتروح للسيرفر = السبب الجاهز + التفاصيل، والحد 500 حرف (التفاصيل 450 علشان السبب).
class ReportScreen extends ConsumerStatefulWidget {
  const ReportScreen({
    super.key,
    required this.bookingId,
    required this.forWorker,
  });

  final String bookingId;
  final bool forWorker;

  @override
  ConsumerState<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends ConsumerState<ReportScreen> {
  static const _otherIndex = -2;
  static const _maxDetails = 450;

  final _details = TextEditingController();
  int? _selected;
  bool _submitted = false;
  bool _sending = false;
  ApiException? _error;

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  List<String> _presets() {
    final l10n = context.l10n;
    return widget.forWorker
        ? [l10n.rpWorkerReason1, l10n.rpWorkerReason2, l10n.rpWorkerReason3]
        : [
            l10n.rpCustomerReason1,
            l10n.rpCustomerReason2,
            l10n.rpCustomerReason3,
          ];
  }

  Future<void> _send() async {
    setState(() {
      _submitted = true;
      _error = null;
    });

    final selected = _selected;
    final details = _details.text.trim();
    if (selected == null || details.isEmpty) return;

    final message =
        selected == _otherIndex ? details : '${_presets()[selected]}: $details';

    setState(() => _sending = true);
    try {
      await ref.read(bookingRepositoryProvider).report(widget.bookingId, message);
      if (!mounted) return;
      context.pop(true);
    } on ApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _sending = false;
        _error = e;
      });
    }
  }

  Widget _option(int index, String label) {
    final scheme = Theme.of(context).colorScheme;
    final selected = _selected == index;

    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(
          selected
              ? Icons.radio_button_checked_rounded
              : Icons.radio_button_unchecked_rounded,
          color: selected ? scheme.primary : scheme.onSurfaceVariant,
        ),
        title: Text(label),
        minVerticalPadding: AppSpacing.s1,
        enabled: !_sending,
        onTap: () => setState(() => _selected = index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final presets = _presets();

    final choiceMissing = _submitted && _selected == null;
    final detailsMissing = _submitted && _details.text.trim().isEmpty;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.rpTitle)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          NoticeBanner(message: l10n.rpInfo, kind: NoticeKind.info),
          const SizedBox(height: AppSpacing.s2),
          if (_error != null) ...[
            NoticeBanner(message: bookingErrorText(l10n, _error!)),
            const SizedBox(height: AppSpacing.s2),
          ],
          Text(l10n.rpReasonTitle, style: theme.textTheme.titleMedium),
          const SizedBox(height: AppSpacing.half),
          for (var i = 0; i < presets.length; i++) _option(i, presets[i]),
          _option(_otherIndex, l10n.rpReasonOther),
          if (choiceMissing)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.half),
              child: Text(
                l10n.rpChoiceError,
                style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
              ),
            ),
          const SizedBox(height: AppSpacing.s2),
          CounterTextField(
            label: l10n.rpDetailsLabel,
            helper: l10n.rpDetailsHelper,
            controller: _details,
            maxLength: _maxDetails,
            enabled: !_sending,
            errorText: detailsMissing ? l10n.rpDetailsError : null,
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border(top: BorderSide(color: scheme.outlineVariant)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.formPadding),
            child: BusyButton(
              label: l10n.rpSend,
              busyLabel: l10n.rpSending,
              isBusy: _sending,
              onPressed: _send,
            ),
          ),
        ),
      ),
    );
  }
}

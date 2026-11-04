import 'package:flutter/material.dart';

import '../../../core/l10n_x.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../worker/domain/worker_models.dart';
import '../../worker/presentation/document_labels.dart';

/// نتيجة شيت «طلب تعديل».
class CorrectionResult {
  const CorrectionResult({required this.note, required this.documentIds});

  final String note;
  final List<String> documentIds;
}

Widget _sheetFrame(BuildContext context, {required Widget child}) {
  final insets = MediaQuery.of(context).viewInsets.bottom;
  return Padding(
    padding: EdgeInsets.only(bottom: insets),
    child: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        child: child,
      ),
    ),
  );
}

/// «طلب تعديل الوثائق»: الأدمن يختار الوثائق المطلوب إعادة رفعها ويكتب ملاحظة للصنايعي.
class CorrectionSheet extends StatefulWidget {
  const CorrectionSheet({super.key, required this.documents});

  final List<WorkerDocument> documents;

  @override
  State<CorrectionSheet> createState() => _CorrectionSheetState();
}

class _CorrectionSheetState extends State<CorrectionSheet> {
  final _note = TextEditingController();
  final Set<String> _selected = {};
  bool _docsError = false;
  bool _noteError = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _send() {
    final note = _note.text.trim();
    setState(() {
      _docsError = _selected.isEmpty;
      _noteError = note.isEmpty;
    });
    if (_docsError || _noteError) return;
    Navigator.of(context)
        .pop(CorrectionResult(note: note, documentIds: _selected.toList()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return _sheetFrame(
      context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.adCorrectionTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.half),
          Text(
            l10n.adCorrectionBody,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.s2),
          Text(l10n.adCorrectionDocs, style: theme.textTheme.titleSmall),
          for (final doc in widget.documents)
            CheckboxListTile(
              value: _selected.contains(doc.id),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(documentTitle(l10n, doc.type)),
              onChanged: (value) => setState(() {
                if (value ?? false) {
                  _selected.add(doc.id);
                } else {
                  _selected.remove(doc.id);
                }
                _docsError = false;
              }),
            ),
          if (_docsError)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.s1),
              child: Text(
                l10n.adCorrectionDocsError,
                style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
              ),
            ),
          const SizedBox(height: AppSpacing.s1),
          CounterTextField(
            label: l10n.adCorrectionNoteLabel,
            hint: l10n.adCorrectionNoteHint,
            controller: _note,
            maxLength: 200,
            errorText: _noteError ? l10n.adCorrectionNoteError : null,
            onChanged: (_) {
              if (_noteError) setState(() => _noteError = false);
            },
          ),
          const SizedBox(height: AppSpacing.s2),
          BusyButton(label: l10n.adCorrectionSend, onPressed: _send),
          const SizedBox(height: AppSpacing.s1),
          BusyButton(
            label: l10n.adCancel,
            style: BusyButtonStyle.outlined,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

/// «سبب رفض الملف»: اختيار سبب جاهز وكتابة التفاصيل. بيرجّع نص السبب اللي هيوصل للصنايعي.
class RejectSheet extends StatefulWidget {
  const RejectSheet({super.key});

  @override
  State<RejectSheet> createState() => _RejectSheetState();
}

class _RejectSheetState extends State<RejectSheet> {
  final _details = TextEditingController();
  int? _choice;
  bool _choiceError = false;
  bool _detailsError = false;

  @override
  void dispose() {
    _details.dispose();
    super.dispose();
  }

  List<String> _reasons(BuildContext context) {
    final l10n = context.l10n;
    return [
      l10n.adRejectReason1,
      l10n.adRejectReason2,
      l10n.adRejectReason3,
      l10n.adRejectReasonOther,
    ];
  }

  void _confirm() {
    final reasons = _reasons(context);
    final details = _details.text.trim();
    setState(() {
      _choiceError = _choice == null;
      _detailsError = details.isEmpty;
    });
    if (_choiceError || _detailsError) return;

    final isOther = _choice == reasons.length - 1;
    final text = isOther ? details : '${reasons[_choice!]}: $details';
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final reasons = _reasons(context);

    return _sheetFrame(
      context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.adRejectTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.half),
          Text(
            l10n.adRejectBody,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.s2),
          for (var i = 0; i < reasons.length; i++)
            _ReasonRow(
              label: reasons[i],
              selected: _choice == i,
              onTap: () => setState(() {
                _choice = i;
                _choiceError = false;
              }),
            ),
          if (_choiceError)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.half),
              child: Text(
                l10n.adRejectChoiceError,
                style: theme.textTheme.bodySmall?.copyWith(color: scheme.error),
              ),
            ),
          const SizedBox(height: AppSpacing.s2),
          CounterTextField(
            label: l10n.adRejectDetailsLabel,
            hint: l10n.adRejectDetailsHint,
            controller: _details,
            maxLength: 200,
            errorText: _detailsError ? l10n.adRejectDetailsError : null,
            onChanged: (_) {
              if (_detailsError) setState(() => _detailsError = false);
            },
          ),
          const SizedBox(height: AppSpacing.s2),
          BusyButton(
            label: l10n.adRejectConfirm,
            style: BusyButtonStyle.destructive,
            onPressed: _confirm,
          ),
          const SizedBox(height: AppSpacing.s1),
          BusyButton(
            label: l10n.adCancel,
            style: BusyButtonStyle.outlined,
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}

/// صف اختيار واحد (راديو) من غير Radio widget علشان ما نتأثرش بتغييرات واجهته.
class _ReasonRow extends StatelessWidget {
  const _ReasonRow({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
          child: Row(
            children: [
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? scheme.primary : scheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppSpacing.s1),
              Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
            ],
          ),
        ),
      ),
    );
  }
}

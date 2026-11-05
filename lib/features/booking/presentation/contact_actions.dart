import 'package:flutter/material.dart';

import '../../../core/format/format_x.dart';
import '../../../core/l10n_x.dart';
import '../../../core/launch/contact_launcher.dart';
import '../../../core/theme/app_tokens.dart';

/// رقم الطرف التاني وجنبه «اتصال» و«واتساب» (يفتحوا برا التطبيق).
/// بيظهروا بس لما السيرفر يبعت الرقم (بعد القبول)، فمفيش قاعدة إخفاء هنا: الرقم null = مش بنعرض حاجة.
class ContactActions extends StatelessWidget {
  const ContactActions({super.key, required this.storedPhone});

  /// الرقم المخزّن (+20XXXXXXXXXX).
  final String storedPhone;

  Future<void> _open(BuildContext context, Future<bool> Function(String) open) async {
    final failedMessage = context.l10n.contactOpenFailed;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await open(storedPhone);
    if (!ok) {
      messenger.showSnackBar(SnackBar(content: Text(failedMessage)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Directionality(
          textDirection: TextDirection.ltr,
          child: SelectableText(
            localPhone(storedPhone),
            style: theme.textTheme.titleMedium,
          ),
        ),
        const SizedBox(height: AppSpacing.s1),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _open(context, ContactLauncher.call),
                icon: const Icon(Icons.call_rounded, size: 20),
                label: Text(l10n.contactCall),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppSpacing.minTouchTarget),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.s1),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => _open(context, ContactLauncher.whatsapp),
                icon: const Icon(Icons.chat_rounded, size: 20),
                label: Text(l10n.contactWhatsapp),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppSpacing.minTouchTarget),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/locale/locale_provider.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/bottom_action_bar.dart';
import '../../../shared/widgets/wk_widgets.dart';

/// «اللغة» من شاشة الحساب: العربية أو English. الاختيار بيتطبّق بزرار «تطبيق».
class LanguageSettingsScreen extends ConsumerStatefulWidget {
  const LanguageSettingsScreen({super.key});

  @override
  ConsumerState<LanguageSettingsScreen> createState() =>
      _LanguageSettingsScreenState();
}

class _LanguageSettingsScreenState
    extends ConsumerState<LanguageSettingsScreen> {
  late String _selected = ref.read(localeProvider).languageCode;
  bool _applying = false;

  Future<void> _apply() async {
    setState(() => _applying = true);
    await ref.read(localeProvider.notifier).setLocale(Locale(_selected));
    if (!mounted) return;
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final current = ref.watch(localeProvider).languageCode;
    final changed = _selected != current;

    final note = !changed
        ? l10n.lgsNoteCurrent
        : (_selected == 'en' ? l10n.lgsNoteToEnglish : l10n.lgsNoteToArabic);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.accLanguage)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          Text(
            l10n.lgsSubtitle,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.s2),
          _LanguageOption(
            title: 'العربية',
            subtitle: l10n.lgsArabicSub,
            selected: _selected == 'ar',
            enabled: !_applying,
            onTap: () => setState(() => _selected = 'ar'),
          ),
          const SizedBox(height: AppSpacing.s1),
          _LanguageOption(
            title: 'English',
            subtitle: l10n.lgsEnglishSub,
            selected: _selected == 'en',
            enabled: !_applying,
            onTap: () => setState(() => _selected = 'en'),
          ),
          const SizedBox(height: AppSpacing.s2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline_rounded,
                  size: 18, color: scheme.onSurfaceVariant),
              const SizedBox(width: AppSpacing.s1),
              Expanded(
                child: Text(
                  note,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: scheme.onSurfaceVariant, height: 1.5),
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: BottomActionBar(
        children: [
          BusyButton(
            label: l10n.lgsApply,
            isBusy: _applying,
            onPressed: changed ? _apply : null,
          ),
        ],
      ),
    );
  }
}

/// خيار لغة: كارت بحدود، والمختار بخلفية وحدّ أخضر وزرار راديو معبّى.
class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.enabled,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final bool selected;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Semantics(
      selected: selected,
      inMutuallyExclusiveGroup: true,
      button: true,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          constraints: const BoxConstraints(minHeight: AppSpacing.minTouchTarget),
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.s2,
            vertical: AppSpacing.s1 + AppSpacing.half,
          ),
          decoration: BoxDecoration(
            color: selected ? scheme.primaryContainer : scheme.surface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: selected ? scheme.primary : scheme.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? scheme.primary : scheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

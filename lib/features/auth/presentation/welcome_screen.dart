import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.formPadding,
                  AppSpacing.s3,
                  AppSpacing.formPadding,
                  AppSpacing.s2,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _CategoryShowcase(),
                    const SizedBox(height: AppSpacing.s3),
                    Text(l10n.welcomeHeadline, style: text.headlineMedium),
                    const SizedBox(height: AppSpacing.s2),
                    Text(
                      l10n.welcomeBody,
                      style: text.bodyLarge
                          ?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.formPadding,
                AppSpacing.s1,
                AppSpacing.formPadding,
                AppSpacing.s2,
              ),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => context.push(AppRoutes.register),
                      child: Text(l10n.createAccount),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.s1),
                  TextButton(
                    onPressed: () => context.push(AppRoutes.login),
                    child: Text(l10n.haveAccount),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryShowcase extends StatelessWidget {
  const _CategoryShowcase();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.s2),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _CategoryCard(
                  icon: Icons.plumbing_rounded,
                  label: l10n.categoryPlumbing,
                ),
              ),
              const SizedBox(width: AppSpacing.s2),
              Expanded(
                child: _CategoryCard(
                  icon: Icons.bolt_rounded,
                  label: l10n.categoryElectrical,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s2),
          Row(
            children: [
              Expanded(
                child: _CategoryCard(
                  icon: Icons.carpenter_rounded,
                  label: l10n.categoryCarpentry,
                ),
              ),
              const SizedBox(width: AppSpacing.s2),
              Expanded(
                child: _CategoryCard(
                  icon: Icons.format_paint_rounded,
                  label: l10n.categoryPainting,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.s2),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: scheme.secondaryContainer,
            child: Icon(icon, color: scheme.onSecondaryContainer),
          ),
          const SizedBox(height: AppSpacing.s1),
          Text(label, style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}
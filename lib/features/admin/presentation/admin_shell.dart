import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../application/admin_providers.dart';

/// الشريط السفلي للأدمن: لوحة التحكم، التوثيق (بدايرة عدد المنتظر)، التصنيفات، حسابي.
class AdminShell extends ConsumerWidget {
  const AdminShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static const _tabs = [
    AppRoutes.adminDashboard,
    AppRoutes.adminVerification,
    AppRoutes.adminCategories,
    AppRoutes.adminAccount,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    var index = _tabs.indexWhere(location.startsWith);
    if (index < 0) index = 0;

    final pending = ref.watch(
      adminDashboardProvider.select((load) => load.data?.pendingCount ?? 0),
    );

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => context.go(_tabs[i]),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard_rounded),
            label: l10n.wkNavDashboard,
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: pending > 0,
              label: Text('$pending'),
              child: const Icon(Icons.verified_user_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: pending > 0,
              label: Text('$pending'),
              child: const Icon(Icons.verified_user_rounded),
            ),
            label: l10n.adNavVerification,
          ),
          NavigationDestination(
            icon: const Icon(Icons.category_outlined),
            selectedIcon: const Icon(Icons.category_rounded),
            label: l10n.adNavCategories,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline_rounded),
            selectedIcon: const Icon(Icons.person_rounded),
            label: l10n.wkNavAccount,
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../notifications/presentation/unread_poller.dart';

/// الشريط السفلي للصنايعي: لوحة التحكم، الطلبات، الإشعارات (بعدّاد)، حسابي.
/// (ترتيبه في العربي من اليمين للشمال بيتعمل تلقائيًا.)
class WorkerShell extends StatelessWidget {
  const WorkerShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static const _tabs = [
    AppRoutes.workerDashboard,
    AppRoutes.workerRequests,
    AppRoutes.workerNotifications,
    AppRoutes.workerAccount,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    var index = _tabs.indexWhere(location.startsWith);
    if (index < 0) index = 0;

    return UnreadPoller(
      child: Scaffold(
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
              icon: const Icon(Icons.assignment_outlined),
              selectedIcon: const Icon(Icons.assignment_rounded),
              label: l10n.wkNavRequests,
            ),
            NavigationDestination(
              icon: const UnreadBadgeIcon(icon: Icons.notifications_outlined),
              selectedIcon: const UnreadBadgeIcon(icon: Icons.notifications_rounded),
              label: l10n.wkNavNotifications,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline_rounded),
              selectedIcon: const Icon(Icons.person_rounded),
              label: l10n.wkNavAccount,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/router/app_router.dart';
import '../../notifications/presentation/unread_poller.dart';

/// الشريط السفلي للعميل: الرئيسية، حجوزاتي، الإشعارات (بعدّاد)، حسابي.
class CustomerShell extends StatelessWidget {
  const CustomerShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static const _tabs = [
    AppRoutes.home,
    AppRoutes.bookings,
    AppRoutes.notifications,
    AppRoutes.profile,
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
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home_rounded),
              label: l10n.cnHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.calendar_month_outlined),
              selectedIcon: const Icon(Icons.calendar_month_rounded),
              label: l10n.cnBookings,
            ),
            NavigationDestination(
              icon: const UnreadBadgeIcon(icon: Icons.notifications_outlined),
              selectedIcon: const UnreadBadgeIcon(icon: Icons.notifications_rounded),
              label: l10n.cnNotifications,
            ),
            NavigationDestination(
              icon: const Icon(Icons.person_outline_rounded),
              selectedIcon: const Icon(Icons.person_rounded),
              label: l10n.cnAccount,
            ),
          ],
        ),
      ),
    );
  }
}

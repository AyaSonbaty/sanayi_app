import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/notification_providers.dart';

/// بيحدّث عدّاد الإشعارات غير المقروءة كل 60 ثانية طول ما التطبيق ظاهر،
/// ومرة كمان أول ما التطبيق يرجع من الخلفية. بيلفّ الشريط السفلي للعميل والصنايعي.
class UnreadPoller extends ConsumerStatefulWidget {
  const UnreadPoller({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<UnreadPoller> createState() => _UnreadPollerState();
}

class _UnreadPollerState extends ConsumerState<UnreadPoller>
    with WidgetsBindingObserver {
  static const _interval = Duration(seconds: 60);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _start();
  }

  void _start() {
    _timer?.cancel();
    _timer = Timer.periodic(
      _interval,
      (_) => ref.read(unreadCountProvider.notifier).refresh(),
    );
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(unreadCountProvider.notifier).refresh();
      _start();
    } else {
      _stop();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// أيقونة بنقطة/رقم الإشعارات غير المقروءة (99+ لو أكتر).
class UnreadBadgeIcon extends ConsumerWidget {
  const UnreadBadgeIcon({super.key, required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(unreadCountProvider);
    return Badge(
      isLabelVisible: count > 0,
      label: Text(count > 99 ? '99+' : '$count'),
      child: Icon(icon),
    );
  }
}

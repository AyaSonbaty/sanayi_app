import 'package:flutter/material.dart';

import '../../../core/l10n_x.dart';
import '../../../shared/widgets/wk_widgets.dart';

/// مكان محجوز لتبويب بيتبني في مرحلة لاحقة (الطلبات والإشعارات في 3، التصنيفات في 4).
class StubScreen extends StatelessWidget {
  const StubScreen({super.key, required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: EmptyState(
        icon: icon,
        title: title,
        body: context.l10n.stubBody,
      ),
    );
  }
}

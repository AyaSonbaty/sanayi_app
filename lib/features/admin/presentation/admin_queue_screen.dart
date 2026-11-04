import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../application/admin_providers.dart';
import '../data/admin_repository.dart';
import '../domain/admin_models.dart';
import 'admin_queue_tile.dart';

const _statuses = ['UnderReview', 'NeedsCorrection', 'Reviewed'];

/// طابور التوثيق: بحث بالاسم وثلاث قوايم (قيد المراجعة، يلزم تعديل، تمت المراجعة).
/// بيعرض لحد 50 ملف في المرة (مفيش تقسيم صفحات في الشاشة لسه).
class AdminQueueScreen extends ConsumerStatefulWidget {
  const AdminQueueScreen({super.key, this.initialStatus});

  final String? initialStatus;

  @override
  ConsumerState<AdminQueueScreen> createState() => _AdminQueueScreenState();
}

class _AdminQueueScreenState extends ConsumerState<AdminQueueScreen> {
  final _search = TextEditingController();
  Timer? _debounce;
  late String _status;
  AdminQueuePage? _page;
  ApiException? _error;
  bool _loading = true;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _status = _statuses.contains(widget.initialStatus)
        ? widget.initialStatus!
        : _statuses.first;
    _load();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final request = ++_requestId;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final page = await ref.read(adminRepositoryProvider).getQueue(
            status: _status,
            query: _search.text,
          );
      if (!mounted || request != _requestId) return;
      setState(() {
        _page = page;
        _loading = false;
      });
    } on ApiException catch (e) {
      if (!mounted || request != _requestId) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  void _onSearchChanged(String _) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), _load);
  }

  void _selectStatus(String status) {
    if (status == _status) return;
    setState(() => _status = status);
    _load();
  }

  Future<void> _open(AdminQueueItem item) async {
    await context.push<bool>(AppRoutes.adminVerificationOf(item.workerId));
    if (!mounted) return;
    _load();
    ref.read(adminDashboardProvider.notifier).reload();
  }

  String _statusLabel(BuildContext context, String status) {
    final l10n = context.l10n;
    return switch (status) {
      'NeedsCorrection' => l10n.vsChipNeedsCorrection,
      'Reviewed' => l10n.adChipReviewed,
      _ => l10n.vsChipUnderReview,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final page = _page;

    final Widget list;
    if (page == null) {
      list = _error != null
          ? LoadErrorView(error: _error!, onRetry: _load)
          : const LoadingView();
    } else if (page.items.isEmpty) {
      list = RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: 360,
              child: EmptyState(
                icon: Icons.fact_check_outlined,
                title: _status == 'UnderReview'
                    ? l10n.adQueueEmptyTitle
                    : l10n.adQueueEmptyOther,
                body: _status == 'UnderReview' ? l10n.adQueueEmptyBody : null,
                actionLabel: l10n.adRefreshList,
                onAction: _load,
              ),
            ),
          ],
        ),
      );
    } else {
      list = RefreshIndicator(
        onRefresh: _load,
        child: ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppSpacing.formPadding),
          itemCount: page.items.length,
separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.s1),          itemBuilder: (context, index) {
            final item = page.items[index];
            return AdminQueueTile(item: item, onTap: () => _open(item));
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adNavVerification)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.formPadding,
              AppSpacing.s1,
              AppSpacing.formPadding,
              0,
            ),
            child: TextField(
              controller: _search,
              onChanged: _onSearchChanged,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: l10n.adSearchHint,
                prefixIcon: const Icon(Icons.search_rounded),
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.formPadding,
              vertical: AppSpacing.s1,
            ),
            child: Row(
              children: [
                for (final status in _statuses) ...[
                  ChoiceChip(
                    label: Text(_statusLabel(context, status)),
                    selected: _status == status,
                    onSelected: (_) => _selectStatus(status),
                  ),
                  const SizedBox(width: AppSpacing.s1),
                ],
              ],
            ),
          ),
          if (_loading && page != null) const LinearProgressIndicator(),
          if (_error != null && page != null)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.formPadding,
                vertical: AppSpacing.s1,
              ),
              child: NoticeBanner(
                message: _error!.isOffline ? l10n.wkOffline : l10n.adActionFailed,
                icon: _error!.isOffline ? Icons.wifi_off_rounded : null,
                actionLabel: l10n.wkRetry,
                onAction: _load,
              ),
            ),
          Expanded(child: list),
        ],
      ),
    );
  }
}

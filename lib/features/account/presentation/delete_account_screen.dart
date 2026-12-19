import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/api_error_text.dart';
import '../../../core/l10n_x.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/router/app_router.dart';
import '../../../core/session/auth_models.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/bottom_action_bar.dart';
import '../../../shared/widgets/wk_widgets.dart';
import '../../auth/application/session_provider.dart';
import '../../booking/presentation/booking_sheets.dart';
import '../data/account_repository.dart';

/// «حذف الحساب» (العميل والصنايعي؛ الأدمن مالوش الصف ده).
/// الخطوات: شرح اللي هيتمسح واللي هيفضل، كلمة المرور، نافذة تأكيد أخيرة.
/// لو نجح الحذف، الجلسة بتتمسح والراوتر بيرجّعنا لشاشة الدخول.
/// لو فيه حجز شغّال (جديد أو مقبول أو جاري) السيرفر بيرفض بـ 409.
class DeleteAccountScreen extends ConsumerStatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  ConsumerState<DeleteAccountScreen> createState() =>
      _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends ConsumerState<DeleteAccountScreen> {
  final _password = TextEditingController();

  bool _deleting = false;
  String? _passwordError;
  ApiException? _apiError;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _onEdited() {
    if (_passwordError != null || _apiError != null) {
      setState(() {
        _passwordError = null;
        _apiError = null;
      });
    }
  }

  Future<void> _delete() async {
    final l10n = context.l10n;
    FocusScope.of(context).unfocus();

    if (_password.text.isEmpty) {
      setState(() {
        _passwordError = l10n.dlErrPasswordRequired;
        _apiError = null;
      });
      return;
    }

    final confirmed = await showConfirmDialog(
      context,
      title: l10n.dlConfirmTitle,
      body: l10n.dlConfirmBody,
      confirmLabel: l10n.dlConfirmAction,
      cancelLabel: l10n.accLogoutCancel,
      destructive: true,
    );
    if (!confirmed || !mounted) return;

    // الـ messenger على مستوى التطبيق كله: الرسالة بتفضل ظاهرة بعد ما الراوتر يشيل الشاشة دي.
    final messenger = ScaffoldMessenger.of(context);
    final doneText = l10n.dlDoneSnack;

    setState(() {
      _deleting = true;
      _passwordError = null;
      _apiError = null;
    });

    try {
      await ref
          .read(accountRepositoryProvider)
          .deleteAccount(password: _password.text);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(doneText)));
      // الجلسة اتمسحت: الراوتر بيفتح شاشة الدخول لوحده.
    } on ApiException catch (e) {
      if (!mounted) return;
      final codes = e.fieldErrors['password'] ?? const <String>[];
      setState(() {
        _deleting = false;
        if (codes.contains('incorrect')) {
          _passwordError = l10n.dlErrPasswordWrong;
        } else if (codes.isNotEmpty) {
          _passwordError = l10n.dlErrPasswordRequired;
        } else {
          _apiError = e;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final user = ref.watch(currentUserProvider);
    final isWorker = user?.role == UserRole.worker;
    final apiError = _apiError;

    final erased = [
      l10n.dlErasedIdentity,
      if (isWorker) l10n.dlErasedWorkerFiles else l10n.dlErasedAddresses,
      if (!isWorker) l10n.dlErasedPhotos,
      l10n.dlErasedNotifications,
      l10n.dlErasedSessions,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.dlTitle),
        leading: BackButton(
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(isWorker ? AppRoutes.workerAccount : AppRoutes.profile),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.formPadding),
        children: [
          if (apiError != null) ...[
            if (apiError.code == ApiCodes.accountHasActiveBookings)
              NoticeBanner(
                message: l10n.dlActiveBookings,
                actionLabel: l10n.dlViewBookings,
                onAction: () => context.go(
                  isWorker ? AppRoutes.workerRequests : AppRoutes.bookings,
                ),
              )
            else
              NoticeBanner(
                message: apiError.isOffline
                    ? l10n.wkOffline
                    : apiErrorText(l10n, apiError),
                icon: apiError.isOffline ? Icons.wifi_off_rounded : null,
              ),
            const SizedBox(height: AppSpacing.s2),
          ],
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: scheme.error, size: 32),
              const SizedBox(width: AppSpacing.s1),
              Expanded(
                child: Text(l10n.dlHeading, style: theme.textTheme.headlineSmall),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s1),
          Text(
            l10n.dlIntro,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: AppSpacing.s3),
          _Section(
            icon: Icons.delete_outline_rounded,
            color: scheme.error,
            title: l10n.dlErasedTitle,
            lines: erased,
          ),
          const SizedBox(height: AppSpacing.s2),
          _Section(
            icon: Icons.history_rounded,
            color: scheme.primary,
            title: l10n.dlKeptTitle,
            lines: [l10n.dlKeptHistory, l10n.dlKeptEmailFree],
          ),
          const SizedBox(height: AppSpacing.s3),
          PasswordField(
            label: l10n.dlPasswordLabel,
            helper: l10n.dlPasswordHelper,
            controller: _password,
            errorText: _passwordError,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.password],
            enabled: !_deleting,
            onChanged: (_) => _onEdited(),
            onSubmitted: (_) => _delete(),
          ),
          const SizedBox(height: AppSpacing.s1),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton(
              onPressed: _deleting
                  ? null
                  : () => context.push(
                        '${AppRoutes.terms}?tab=privacy',
                      ),
              child: Text(l10n.dlPrivacyLink),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomActionBar(
        children: [
          BusyButton(
            label: l10n.dlButton,
            busyLabel: l10n.dlButtonBusy,
            isBusy: _deleting,
            style: BusyButtonStyle.destructive,
            onPressed: _delete,
          ),
        ],
      ),
    );
  }
}

/// مجموعة نقاط بعنوان وأيقونة (اللي هيتمسح / اللي هيفضل).
class _Section extends StatelessWidget {
  const _Section({
    required this.icon,
    required this.color,
    required this.title,
    required this.lines,
  });

  final IconData icon;
  final Color color;
  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return OutlinedCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: AppSpacing.s1),
              Expanded(child: Text(title, style: theme.textTheme.titleSmall)),
            ],
          ),
          const SizedBox(height: AppSpacing.s1),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.half),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Icon(Icons.circle, size: 6, color: color),
                  ),
                  const SizedBox(width: AppSpacing.s1),
                  Expanded(child: Text(line, style: theme.textTheme.bodyMedium)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

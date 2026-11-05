import '../../../l10n/app_localizations.dart';
import '../domain/booking_models.dart';

/// عنوان خانة الموعد بحسب الحالة. في التفاصيل الجاري بيقول «بدأ التنفيذ»، وفي القايمة «الموعد المؤكد».
String bookingDateLabel(
  AppLocalizations l10n,
  BookingStatus status, {
  required bool detail,
}) =>
    switch (status) {
      BookingStatus.pending => l10n.bkDatePending,
      BookingStatus.accepted => l10n.bkDateConfirmed,
      BookingStatus.inProgress =>
        detail ? l10n.bkDateStarted : l10n.bkDateConfirmed,
      BookingStatus.completed => l10n.bkDateDone,
      BookingStatus.rejected || BookingStatus.cancelled => l10n.bkDateRequested,
    };

/// الرسالة اللي فوق تفاصيل الحجز بحسب الحالة والطرف.
String bookingStatusMessage(
  AppLocalizations l10n,
  BookingStatus status, {
  required bool forWorker,
}) {
  if (forWorker) {
    return switch (status) {
      BookingStatus.pending => l10n.bkMsgPendingW,
      BookingStatus.accepted => l10n.bkMsgAcceptedW,
      BookingStatus.inProgress => l10n.bkMsgInProgressW,
      BookingStatus.completed => l10n.bkMsgCompletedW,
      BookingStatus.rejected => l10n.bkMsgRejectedW,
      BookingStatus.cancelled => l10n.bkMsgCancelledW,
    };
  }
  return switch (status) {
    BookingStatus.pending => l10n.bkMsgPendingC,
    BookingStatus.accepted => l10n.bkMsgAcceptedC,
    BookingStatus.inProgress => l10n.bkMsgInProgressC,
    BookingStatus.completed => l10n.bkMsgCompletedC,
    BookingStatus.rejected => l10n.bkMsgRejectedC,
    BookingStatus.cancelled => l10n.bkMsgCancelledC,
  };
}

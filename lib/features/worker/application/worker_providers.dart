import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/application/load_notifier.dart';
import '../data/worker_repository.dart';
import '../domain/worker_models.dart';

List<WorkerDocument> _withDocument(
  List<WorkerDocument> docs,
  WorkerDocument doc,
) =>
    [
      for (final d in docs)
        if (d.type != doc.type) d,
      doc,
    ];

List<WorkerDocument> _withoutDocument(List<WorkerDocument> docs, String id) =>
    [
      for (final d in docs)
        if (d.id != id) d,
    ];

/// ملف الصنايعي: مصدر الحقيقة لخطوات التسجيل الخمس.
class WorkerProfileNotifier extends LoadNotifier<WorkerProfile> {
  @override
  Future<WorkerProfile> fetch() =>
      ref.read(workerRepositoryProvider).getProfile();

  void applyDocument(WorkerDocument doc) {
    final current = state.data;
    if (current == null) return;
    setData(current.copyWith(documents: _withDocument(current.documents, doc)));
  }

  void dropDocument(String id) {
    final current = state.data;
    if (current == null) return;
    setData(current.copyWith(documents: _withoutDocument(current.documents, id)));
  }

  void markHasPhoto() {
    final current = state.data;
    if (current == null) return;
    setData(current.copyWith(hasPhoto: true));
  }
}

final workerProfileProvider =
    NotifierProvider<WorkerProfileNotifier, Load<WorkerProfile>>(
  WorkerProfileNotifier.new,
);

/// حالة التوثيق (شاشات الحالة وإعادة رفع الوثائق).
class WorkerVerificationNotifier extends LoadNotifier<WorkerVerification> {
  @override
  Future<WorkerVerification> fetch() =>
      ref.read(workerRepositoryProvider).getVerification();

  void applyDocument(WorkerDocument doc) {
    final current = state.data;
    if (current == null) return;
    setData(current.withDocuments(_withDocument(current.documents, doc)));
  }

  void dropDocument(String id) {
    final current = state.data;
    if (current == null) return;
    setData(current.withDocuments(_withoutDocument(current.documents, id)));
  }
}

final workerVerificationProvider =
    NotifierProvider<WorkerVerificationNotifier, Load<WorkerVerification>>(
  WorkerVerificationNotifier.new,
);

/// لوحة الصنايعي (الأعداد وحالة التوثيق).
class WorkerDashboardNotifier extends LoadNotifier<WorkerDashboard> {
  @override
  Future<WorkerDashboard> fetch() =>
      ref.read(workerRepositoryProvider).getDashboard();
}

final workerDashboardProvider =
    NotifierProvider<WorkerDashboardNotifier, Load<WorkerDashboard>>(
  WorkerDashboardNotifier.new,
);

/// بعد أي إجراء بيغيّر الحالة (إرسال، إعادة إرسال) بنحدّث التلاتة.
void refreshWorkerState(WidgetRef ref) {
  ref.read(workerProfileProvider.notifier).reload();
  ref.read(workerVerificationProvider.notifier).reload();
  ref.read(workerDashboardProvider.notifier).reload();
}

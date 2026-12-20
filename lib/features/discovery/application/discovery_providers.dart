import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/application/load_notifier.dart';
import '../../shared/application/paged_notifier.dart';
import '../data/discovery_repository.dart';
import '../domain/discovery_models.dart';

/// فلاتر البحث الحالية. الشاشة بتضبطها لما تتفتح، وبتنده [WorkerSearchNotifier.reload] بعدها.
class WorkerFilterNotifier extends Notifier<WorkerFilter> {
  @override
  WorkerFilter build() => const WorkerFilter();

  void set(WorkerFilter filter) => state = filter;
}

final workerFilterProvider =
    NotifierProvider<WorkerFilterNotifier, WorkerFilter>(WorkerFilterNotifier.new);

/// نتايج البحث. من غير تحميل تلقائي: الشاشة تضبط الفلتر الأول وبعدين تنده reload.
class WorkerSearchNotifier extends PagedNotifier<WorkerSummary> {
  @override
  bool get autoLoad => false;

  @override
  String idOf(WorkerSummary item) => item.id;

  @override
  Future<PageResult<WorkerSummary>> fetchPage(int page, int pageSize) async {
    final result = await ref.read(discoveryRepositoryProvider).search(
          filter: ref.read(workerFilterProvider),
          page: page,
          pageSize: pageSize,
        );
    return PageResult(items: result.items, total: result.total);
  }
}

final workerSearchProvider =
    NotifierProvider<WorkerSearchNotifier, PagedState<WorkerSummary>>(
  WorkerSearchNotifier.new,
);

/// صورة صنايعي (بالـ id). بتتحمّل مرة وتتخزّن في الذاكرة لحد ما التطبيق يتقفل.
/// أي خطأ بيرجّع null، فالكارت بيعرض الحرف الأول بدل الصورة.
final workerPhotoProvider = FutureProvider.family<Uint8List?, String>((ref, id) async {
  try {
    return await ref.read(discoveryRepositoryProvider).getWorkerPhoto(id);
  } catch (_) {
    return null;
  }
});

/// «الأعلى تقييمًا» في الرئيسية: أول 5 بالترتيب الافتراضي.
class TopWorkersNotifier extends LoadNotifier<List<WorkerSummary>> {
  @override
  Future<List<WorkerSummary>> fetch() async {
    final page = await ref.read(discoveryRepositoryProvider).search(
          filter: const WorkerFilter(),
          page: 1,
          pageSize: 5,
        );
    return page.items;
  }
}

final topWorkersProvider =
    NotifierProvider<TopWorkersNotifier, Load<List<WorkerSummary>>>(
  TopWorkersNotifier.new,
);

/// الصنايعي اللي شاشة «كل التقييمات» بتعرض تقييماته (الشاشة بتضبطه قبل ما تحمّل).
class ReviewsTargetNotifier extends Notifier<String?> {
  @override
  String? build() => null;

  void set(String? workerId) => state = workerId;
}

final reviewsTargetProvider =
    NotifierProvider<ReviewsTargetNotifier, String?>(ReviewsTargetNotifier.new);

/// تقييمات صنايعي واحد بصفحات. من غير تحميل تلقائي: الشاشة تضبط الهدف وبعدين تنده reload.
class WorkerReviewsNotifier extends PagedNotifier<WorkerReview> {
  @override
  bool get autoLoad => false;

  @override
  String idOf(WorkerReview item) => item.id;

  @override
  Future<PageResult<WorkerReview>> fetchPage(int page, int pageSize) async {
    final workerId = ref.read(reviewsTargetProvider);
    if (workerId == null) return const PageResult(items: [], total: 0);

    final result = await ref
        .read(discoveryRepositoryProvider)
        .getReviews(workerId, page: page, pageSize: pageSize);
    return PageResult(items: result.items, total: result.total);
  }
}

final workerReviewsProvider =
    NotifierProvider<WorkerReviewsNotifier, PagedState<WorkerReview>>(
  WorkerReviewsNotifier.new,
);

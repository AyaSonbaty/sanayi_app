import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../auth/application/session_provider.dart';

/// صفحة واحدة جاية من السيرفر.
class PageResult<T> {
  const PageResult({required this.items, required this.total});

  final List<T> items;
  final int total;
}

/// حالة قايمة بصفحات: العناصر المحمّلة + الإجمالي + هل بيحمّل + الأخطاء.
class PagedState<T> {
  const PagedState({
    this.items = const [],
    this.total = 0,
    this.loaded = false,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.error,
    this.loadMoreError,
  });

  final List<dynamic> items;
  final int total;

  /// اتحمّلت أول صفحة بنجاح مرة على الأقل.
  final bool loaded;
  final bool isLoading;
  final bool isLoadingMore;
  final ApiException? error;
  final ApiException? loadMoreError;

  List<T> typed() => items.cast<T>();

  bool get hasMore => items.length < total;
  bool get isEmpty => loaded && items.isEmpty;

  /// بتاخد قيم جديدة وبتصفّر الأخطاء والـ flags المؤقتة (اللي مش اتبعتت يترجع للأصل).
  PagedState<T> next({
    List<dynamic>? items,
    int? total,
    bool? loaded,
    bool isLoading = false,
    bool isLoadingMore = false,
    ApiException? error,
    ApiException? loadMoreError,
  }) =>
      PagedState<T>(
        items: items ?? this.items,
        total: total ?? this.total,
        loaded: loaded ?? this.loaded,
        isLoading: isLoading,
        isLoadingMore: isLoadingMore,
        error: error,
        loadMoreError: loadMoreError,
      );
}

/// أساس كل قايمة بصفحات (الحجوزات، الطلبات، الإشعارات، نتايج البحث).
/// - بيحمّل أول ما حد يستخدمه (إلا لو [autoLoad] false: الشاشة هي اللي بتنده [reload]).
/// - بيرجع فاضي ويعيد التحميل لما المستخدم يتغيّر (خروج ودخول بحساب تاني).
/// - [reload] بتسيب العناصر القديمة ظاهرة لحد ما الجديدة توصل.
abstract class PagedNotifier<T> extends Notifier<PagedState<T>> {
  static const pageSize = 20;

  int _generation = 0;
  int _nextPage = 2;

  /// معرّف العنصر، علشان ما يتكررش لو السيرفر زوّد عناصر جديدة بين الصفحات.
  String idOf(T item);

  Future<PageResult<T>> fetchPage(int page, int pageSize);

  bool get autoLoad => true;

  @override
  PagedState<T> build() {
    final generation = ++_generation;
    final who = ref.watch(sessionProvider.select((s) => s?.user.email));
    if (who == null || !autoLoad) return PagedState<T>();

    Future<void>.microtask(() {
      if (generation == _generation) reload();
    });
    return PagedState<T>(isLoading: true);
  }

  Future<void> reload() async {
    final generation = _generation;
    state = state.next(isLoading: true);
    try {
      final result = await fetchPage(1, pageSize);
      if (generation != _generation) return;
      _nextPage = 2;
      state = PagedState<T>(
        items: result.items,
        total: result.total,
        loaded: true,
      );
    } on ApiException catch (e) {
      if (generation != _generation) return;
      state = state.next(error: e);
    }
  }

  Future<void> loadMore() async {
    final current = state;
    if (!current.loaded ||
        current.isLoading ||
        current.isLoadingMore ||
        !current.hasMore) {
      return;
    }

    final generation = _generation;
    state = current.next(isLoadingMore: true);
    try {
      final result = await fetchPage(_nextPage, pageSize);
      if (generation != _generation) return;
      _nextPage++;

      final known = <String>{for (final item in state.typed()) idOf(item)};
      final fresh = [
        for (final item in result.items)
          if (!known.contains(idOf(item))) item,
      ];
      state = state.next(
        items: [...state.items, ...fresh],
        total: result.total,
      );
    } on ApiException catch (e) {
      if (generation != _generation) return;
      state = state.next(loadMoreError: e);
    }
  }
}

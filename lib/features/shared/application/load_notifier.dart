import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../auth/application/session_provider.dart';

/// حالة تحميل بسيطة: بيانات (ممكن قديمة) + خطأ + هل بيحمّل.
/// بنكتبها بإيدينا بدل AsyncValue علشان الخطأ ما يتبعتش لإعادة المحاولة التلقائية
/// في Riverpod 3 (كانت هتفضل تعيد الطلب وإحنا عاوزين زرار «إعادة المحاولة» بإيد المستخدم).
class Load<T> {
  const Load({this.data, this.error, this.isLoading = false});

  final T? data;
  final ApiException? error;
  final bool isLoading;

  bool get hasData => data != null;
}

/// أساس كل Provider بيجيب بيانات من الـ API.
/// - بيحمّل أول ما حد يستخدمه.
/// - بيعيد التحميل من الأول لما المستخدم يتغيّر (تسجيل خروج ودخول بحساب تاني).
/// - [reload] بتسيب البيانات القديمة ظاهرة لحد ما الجديدة توصل.
abstract class LoadNotifier<T> extends Notifier<Load<T>> {
  int _generation = 0;

  Future<T> fetch();

  @override
  Load<T> build() {
    final generation = ++_generation;
    final who = ref.watch(sessionProvider.select((s) => s?.user.email));
    if (who == null) return Load<T>();

    Future<void>.microtask(() {
      if (generation == _generation) reload();
    });
    return Load<T>(isLoading: true);
  }

  Future<void> reload() async {
    final generation = _generation;
    state = Load<T>(data: state.data, isLoading: true);
    try {
      final data = await fetch();
      if (generation != _generation) return;
      state = Load<T>(data: data);
    } on ApiException catch (e) {
      if (generation != _generation) return;
      state = Load<T>(data: state.data, error: e);
    }
  }

  void setData(T data) => state = Load<T>(data: data);
}

import 'dart:async';
import 'package:get/get.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

/// كنترولر متابعة الاتصال بالإنترنت
class ConnectionController extends GetxController {
  // اسم مسار شاشة عدم الاتصال (تأكد إنه نفس الاسم في routes)
  static const String noConnectionRoute = '/no_connection';

  final Connectivity _connectivity = Connectivity();

  // ✅ التغيير هنا: صار Stream يرجّع List<ConnectivityResult>
  StreamSubscription<List<ConnectivityResult>>? _sub;

  @override
  void onInit() {
    super.onInit();
    _initConnectivity();
  }

  /// ✅ التغيير هنا: تحويل List<ConnectivityResult> إلى ConnectivityResult واحد
  ConnectivityResult _pickResult(List<ConnectivityResult> results) {
    // لو فاضية اعتبره none
    if (results.isEmpty) return ConnectivityResult.none;

    // لو فيها none فقط → Offline
    if (results.length == 1 && results.first == ConnectivityResult.none) {
      return ConnectivityResult.none;
    }

    // لو فيها أكثر من نوع، اختر أول قيمة ليست none
    return results.firstWhere(
      (r) => r != ConnectivityResult.none,
      orElse: () => ConnectivityResult.none,
    );
  }

  /// فحص أولي + تشغيل الاستماع لأي تغيّر في الاتصال
  Future<void> _initConnectivity() async {
    try {
      // ✅ فحص أولي (صار يرجّع List)
      final List<ConnectivityResult> results =
          await _connectivity.checkConnectivity();
      final ConnectivityResult result = _pickResult(results);
      _handleStatus(result);

      // ✅ متابعة التغيّر في الاتصال (صار يرجّع List)
      _sub = _connectivity.onConnectivityChanged.listen((results) {
        final ConnectivityResult result = _pickResult(results);
        _handleStatus(result);
      });
    } catch (_) {
      // لو صار خطأ اعتبره بدون إنترنت
      _handleStatus(ConnectivityResult.none);
    }
  }

  /// التعامل مع حالة الاتصال
  void _handleStatus(ConnectivityResult result) {
    final bool connected = result == ConnectivityResult.mobile ||
        result == ConnectivityResult.wifi ||
        result == ConnectivityResult.ethernet;

    if (!connected) {
      // مافيش إنترنت → افتح شاشة no_connection لو مش مفتوحة أصلاً
      if (Get.currentRoute != noConnectionRoute) {
        Get.toNamed(noConnectionRoute);
      }
    } else {
      // في إنترنت → لو نحن واقفين على شاشة no_connection رجّعنا للي قبلها
      if (Get.currentRoute == noConnectionRoute) {
        final canPop = Get.key.currentState?.canPop() ?? false;
        if (canPop) {
          Get.back(); // يرجع لنفس الشاشة اللي كان فيها المستخدم
        }
        // لو ما يقدرش يرجع (نادرًا)، نخليه زي ما هو عشان ما نطيحوش في خطأ
      }
    }
  }

  /// زر "إعادة المحاولة" في شاشة no_connection
  Future<void> retryConnection() async {
    // ✅ صار يرجّع List
    final List<ConnectivityResult> results =
        await _connectivity.checkConnectivity();
    final ConnectivityResult result = _pickResult(results);
    _handleStatus(result);
  }

  @override
  void onClose() {
    _sub?.cancel();
    super.onClose();
  }
}

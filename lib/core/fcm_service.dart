import 'dart:async';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'api_service.dart';
import 'session.dart';

class FcmService {
  FcmService._();

  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  static bool _initialized = false;
  static StreamSubscription<String>? _tokenRefreshSub;

  /// استدعِها بعد تسجيل الدخول (لأنها تحتاج userId لإرسال التوكن للسيرفر)
  static Future<void> initForLoggedInUser() async {
    if (_initialized) return;
    _initialized = true;

    // 1) صلاحيات الإشعارات
    await _requestPermission();

    // 2) على iOS لازم APNs Token يكون جاهز قبل getToken()
    if (Platform.isIOS) {
      final apnsOk = await _ensureApnsTokenReady();
      if (!apnsOk) {
        // لا نكسر التطبيق — فقط نوقف تهيئة الإشعارات
        debugPrint('⚠️ APNs token not ready. Skipping FCM token on iOS for now.');
        return;
      }
    }

    // 3) الآن فقط اطلب FCM Token
    final token = await _safeGetFcmToken();
    debugPrint('🔥 FCM Token: $token');

    // 4) ارساله للسيرفر لو فيه مستخدم مسجل
    await _sendTokenIfUserLoggedIn(token);

    // 5) تغيّر التوكن
    _tokenRefreshSub?.cancel();
    _tokenRefreshSub = _messaging.onTokenRefresh.listen((newToken) async {
      debugPrint('♻️ New FCM Token: $newToken');
      await _sendTokenIfUserLoggedIn(newToken);
    });

    // 6) رسائل أثناء فتح التطبيق
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('📩 onMessage: ${message.messageId}');
      _showInAppNotification(message);
    });

    // 7) فتح التطبيق من إشعار
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('📩 onMessageOpenedApp: ${message.messageId}');
      _handleNotificationClick(message);
    });

    // 8) رسالة فتحت التطبيق وهو مطفي
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationClick(initialMessage);
    }
  }

  static Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint('🔔 iOS permission: ${settings.authorizationStatus}');
  }

  /// ينتظر APNs Token على iOS (مع محاولات).
  /// يرجع true إذا جاهز، false إذا لم يتوفر (مثل Simulator أو إعدادات ناقصة).
  static Future<bool> _ensureApnsTokenReady() async {
    // أحياناً يلزم "نكت" FCM ليبدأ iOS بإرجاع APNs token
    try {
      await _messaging.setAutoInitEnabled(true);
    } catch (_) {}

    String? apnsToken;

    for (int i = 0; i < 12; i++) {
      apnsToken = await _messaging.getAPNSToken();
      if (apnsToken != null && apnsToken.isNotEmpty) {
        debugPrint('✅ APNs Token ready');
        return true;
      }
      await Future.delayed(const Duration(milliseconds: 700));
    }

    debugPrint('❌ APNs Token is still null (likely Simulator or missing iOS push setup)');
    return false;
  }

  /// getToken بطريقة آمنة حتى لو صار Exception
  static Future<String?> _safeGetFcmToken() async {
    try {
      return await _messaging.getToken();
    } catch (e, st) {
      debugPrint('❌ getToken error: $e\n$st');
      return null;
    }
  }

  static Future<void> _sendTokenIfUserLoggedIn(String? token) async {
    final Object? rawUserId = Session.userId; // ممكن تكون Object? / dynamic / String / int
    if (token == null || token.isEmpty) return;

    if (rawUserId == null) {
      debugPrint('ℹ️ userId is null -> skip sending token');
      return;
    }

    // ✅ تحويل آمن وصريح (يحل مشكلة Object? -> int?)
    final int? uid = rawUserId is int
        ? rawUserId
        : int.tryParse(rawUserId.toString());

    if (uid == null) {
      debugPrint('⚠️ userId not int/parsable -> skip sending token. userId=$rawUserId');
      return;
    }

    await _sendTokenToServer(uid, token);
  }

  static Future<void> _sendTokenToServer(int userId, String token) async {
    try {
      final api = ApiService();
      final res = await api.postJson('save_fcm_token.php', {
        'user_id': userId,
        'fcm_token': token,
        'platform': Platform.isIOS ? 'ios' : 'android',
      });

      debugPrint('✅ save_fcm_token response: $res');
    } catch (e, st) {
      debugPrint('❌ Error saving FCM token: $e\n$st');
    }
  }

  static void _showInAppNotification(RemoteMessage message) {
    final title = message.notification?.title ?? 'إشعار جديد';
    final body = message.notification?.body ?? '';

    Get.snackbar(
      title,
      body,
      snackPosition: SnackPosition.TOP,
      backgroundColor: Colors.black87,
      colorText: Colors.white,
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 4),
    );
  }

  static void _handleNotificationClick(RemoteMessage message) {
    final data = message.data;
    final type = data['type'] ?? '';

    if (type == 'order_assigned') {
      final orderId = int.tryParse('${data['order_id'] ?? ''}');
      if (orderId != null) {
        // Get.toNamed(AppRoutes.orderTracking, arguments: orderId);
      }
    } else if (type == 'broadcast') {
      // Get.toNamed(AppRoutes.home);
    }
  }

  /// اختياري: إذا تحب تنظف الاشتراكات عند logout
  static Future<void> dispose() async {
    await _tokenRefreshSub?.cancel();
    _tokenRefreshSub = null;
    _initialized = false;
  }
}

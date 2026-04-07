import 'dart:async';
import 'dart:io'; // ✅ إضافة: نحتاج Platform.isIOS / isAndroid
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

// 🆕 لاستعمال Get في التنقل
import 'package:get/get.dart';
// 🆕 شاشة تتبّع الطلب
import 'package:iforenta_app_2/modules/orders/my_orders_page.dart';

import 'api_service.dart';
// import 'env.dart';
import 'session.dart';

/// لازم تكون دالة توب-ليفل (برا أي كلاس) لمعالجة الرسائل في الخلفية
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  await NotificationService.showFlutterNotification(message);
}

class NotificationService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin _fln =
      FlutterLocalNotificationsPlugin();

  static bool _initialized = false;

  /// تهيئة Firebase + FCM + Local Notifications
  static Future<void> init() async {
    if (_initialized) return;

    // Firebase core
    await Firebase.initializeApp();

    // Local notifications (أيقونة داخل التطبيق)
    await _initLocalNotifications();

    // ربط الهاندلر في الخلفية
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    // طلب سماح بالإشعارات
    await _requestPermission();

    // ✅ iOS: لازم ننتظر APNs Token قبل getToken()
    if (Platform.isIOS) {
      final ok = await _ensureApnsTokenReady();
      if (!ok) {
        if (kDebugMode) {
          debugPrint(
              '⚠️ APNs token not ready on iOS. Skipping getToken to avoid crash.');
        }
        _initialized = true; // نخلي الخدمة "مفعلة" بدون كسر التطبيق
        return;
      }
    }

    // الاستماع للرسائل في foreground
    FirebaseMessaging.onMessage.listen(showFlutterNotification);

    // لما يضغط على الإشعار ويفتح التطبيق (من الخلفية)
    FirebaseMessaging.onMessageOpenedApp.listen((message) {
      debugPrint('🔔 Notification opened (background): ${message.data}');
      _MyOrdersPageScreen();
    });

    // لو التطبيق كان مقفول بالكامل وفتحوه من الإشعار
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();
    if (initialMessage != null) {
      debugPrint(
          '🔔 App opened from terminated by notification: ${initialMessage.data}');
      _MyOrdersPageScreen();
    }

    // الحصول على التوكن وحفظه في السيرفر
    final token = await _safeGetFcmToken();
    if (kDebugMode) {
      debugPrint('📲 FCM Token: $token');
    }
    if (token != null) {
      await _saveTokenToServer(token);
    }

    _initialized = true;
  }

  static Future<void> _initLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher', // تأكد أن عندك أيقونة
    );

    // ✅ iOS settings
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false, // لأننا نطلبها من FirebaseMessaging
      requestBadgePermission: false,
      requestSoundPermission: false,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    // 🆕 لما يضغط على الإشعار المحلي
    await _fln.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        debugPrint(
            '🔔 Local notification tapped. payload=${response.payload}');
        _MyOrdersPageScreen();
      },
    );
  }

  static Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (kDebugMode) {
      debugPrint('🔔 Notification permission: ${settings.authorizationStatus}');
    }
  }

  /// ✅ iOS: ننتظر APNs Token قبل getToken()
  static Future<bool> _ensureApnsTokenReady() async {
    try {
      await _messaging.setAutoInitEnabled(true);
    } catch (_) {}

    String? apnsToken;

    for (int i = 0; i < 12; i++) {
      apnsToken = await _messaging.getAPNSToken();
      if (apnsToken != null && apnsToken.isNotEmpty) {
        if (kDebugMode) debugPrint('✅ APNs Token ready');
        return true;
      }
      await Future.delayed(const Duration(milliseconds: 700));
    }

    if (kDebugMode) {
      debugPrint(
          '❌ APNs Token is still null (likely Simulator or missing iOS push setup)');
    }
    return false;
  }

  /// ✅ getToken بطريقة آمنة حتى لو صار Exception
  static Future<String?> _safeGetFcmToken() async {
    try {
      return await _messaging.getToken();
    } catch (e, st) {
      if (kDebugMode) {
        debugPrint('❌ getToken error: $e\n$st');
      }
      return null;
    }
  }

  /// إظهار الإشعار محلياً (Foreground + Background)
  static Future<void> showFlutterNotification(RemoteMessage message) async {
    final notification = message.notification;

    // لو الإشعار فاضي نتجاهلو
    if (notification == null) return;

    // ✅ Android channel
    const androidDetails = AndroidNotificationDetails(
      'evoranta_general', // ID القناة
      'الاشعارات العامة', // اسم القناة
      channelDescription: 'إشعارات تطبيق إيفورانتا',
      importance: Importance.max,
      priority: Priority.high,
    );

    // ✅ iOS details
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _fln.show(
      notification.hashCode,
      notification.title ?? 'إشعار جديد',
      notification.body ?? '',
      details,
      // نخلي الـ payload زي ما هو (data.toString) عشان ما نكسر ولا شي
      payload: message.data.toString(),
    );
  }

  /// حفظ FCM Token في السيرفر مربوط بالمستخدم
  static Future<void> _saveTokenToServer(String token) async {
    try {
      final userId = await Session.userId();
      if (userId == null || userId == 0) {
        if (kDebugMode) {
          debugPrint('⚠ لا يوجد مستخدم مسجل حالياً، لن نحفظ التوكن.');
        }
        return;
      }

      final api = ApiService();
      final res = await api.post(
        'notify/save_fcm_token.php', // ✅ المسار الصحيح
        body: {
          'user_id': userId,
          'fcm_token': token,
          // ✅ platform صح حسب الجهاز
          'platform': Platform.isIOS ? 'ios' : 'android',
        },
      );

      if (kDebugMode) {
        debugPrint('✅ تم حفظ FCM token في السيرفر: $res');
      }
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ فشل حفظ FCM token: $e');
      }
    }
  }

  /// 🆕 فتح شاشة تتبّع الطلب عند الضغط على الإشعار
  static void _MyOrdersPageScreen() {
    // لو التطبيق فيه navigation جاهز (GetX) نستخدمه
    // هنا نفتح واجهة OrderTrackingView مباشرة
    try {
      Get.to(() => const MyOrdersPage());
    } catch (e) {
      if (kDebugMode) {
        debugPrint('❌ فشل فتح شاشة تتبّع الطلب: $e');
      }
    }
  }
}

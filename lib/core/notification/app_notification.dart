import 'package:app_smartedu_3220/common/enums/dialog_type.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/navigator_key_service.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:toastification/toastification.dart';

class AppNotification {
  static FlutterLocalNotificationsPlugin? flutterLocalNotificationsPlugin;
  static final FirebaseMessaging _firebaseMessaging =
      FirebaseMessaging.instance;

  static Future<void> _initializeNoti() async {
    var androidInitialize = const AndroidInitializationSettings(
      '@mipmap/launcher_icon',
    );
    var darwinInitialize = const DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    var initializationSettings = InitializationSettings(
      android: androidInitialize,
      iOS: darwinInitialize,
    );
    await flutterLocalNotificationsPlugin?.initialize(initializationSettings);
  }

  static Future<void> initialize() async {
    await _initializeNoti();

    await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
    await _checkAndRequestNotificationPermission();
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );

    FirebaseMessaging.onBackgroundMessage(_myBackgroundMessageHandler);
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("================");
      print("=========${message.data}=======");
      print("=========${message.notification?.body}=======");
      print("================");
      if (message.notification != null) {
        await showBigTextNotification(
          title: message.notification?.title ?? 'Tiêu đề',
          body: message.notification?.body ?? 'Nội dung',
        );

        if (message.data['type_message'] == 'logout') {
          final navigatorKey = NavigatorKeyService.instance.navigatorKey;
          final context = navigatorKey.currentContext;
          if (context != null) {
            onLogout(context, type: DialogType.ok);
          }
        }
      }
    });
  }

  static Future<void> showBigTextNotification({
    var id = 0,
    required String title,
    required String body,
    var payload,
  }) async {
    AndroidNotificationDetails androidNotificationDetails =
        const AndroidNotificationDetails(
          'smart_edu',
          'notification',
          playSound: true,
          icon: '@mipmap/launcher_icon',
          sound: RawResourceAndroidNotificationSound('notification_sound'),
          importance: Importance.max,
          colorized: true,
          // color: AppColors.primary,
          priority: Priority.high,
        );

    var noti = NotificationDetails(
      android: androidNotificationDetails,
      iOS: const DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        sound: 'notification_sound.mp3',
      ),
    );
    await flutterLocalNotificationsPlugin?.show(id, title, body, noti);
  }

  static Future<dynamic> _myBackgroundMessageHandler(
    RemoteMessage message,
  ) async {
    print("================");
    print("=========${message.data}=======");
    print("=========${message.notification?.body}=======");
    print("================");
    await showBigTextNotification(
      title: message.notification?.title ?? 'Tiêu đề',
      body: message.notification?.body ?? 'Nội dung',
    );
  }

  static Future<void> _checkAndRequestNotificationPermission() async {
    NotificationSettings settings = await _firebaseMessaging
        .getNotificationSettings();

    if (settings.authorizationStatus == AuthorizationStatus.notDetermined) {
      await _firebaseMessaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
      );
    } else if (settings.authorizationStatus == AuthorizationStatus.denied) {
      // EasyLoading.showToast('Bạn chưa cấp quyền thông báo cho ứng dụng');
      print("Người dùng chưa cấp quyền thông báo");
    } else if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('Người dùng đã cấp quyền thông báo.');
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      print('Người dùng đã cấp quyền tạm thời.');
    }

    bool? granted = await flutterLocalNotificationsPlugin
        ?.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.areNotificationsEnabled();

    if (granted == false) {
      print("🔴 Ứng dụng chưa có quyền thông báo!");
    } else {
      print("✅ Ứng dụng có quyền thông báo.");
    }
  }

  static Future<void> checkAndShowPermissionStatus() async {
    NotificationSettings settings = await _firebaseMessaging
        .getNotificationSettings();

    if (settings.authorizationStatus == AuthorizationStatus.denied) {
      final context = sl<NavigatorKeyService>().navigatorKey.currentContext!;
      showAppToast(
        context,
        title: "Thông báo",
        des: 'Bạn chưa cấp quyền thông báo cho ứng dụng',
        type: ToastificationType.error,
      );
    }
  }
}

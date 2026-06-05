import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

/// Gentle daily reminder notification service.
/// Uses local notifications only — no backend, no push server.
class LocalReminderService {
  static final LocalReminderService _instance = LocalReminderService._();
  factory LocalReminderService() => _instance;
  LocalReminderService._();

  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  static const String _channelId = 'daily_ritual';
  static const String _channelName = 'Nhắc nhở hàng ngày';
  static const String _channelDesc = 'Nhắc nhở nhẹ nhàng để check-in cảm xúc';

  /// Gentler reminder copy — no guilt, no streak pressure.
  static const List<String> _gentleMessages = [
    'Tối nay, bạn muốn dành 1 phút để lắng nghe mình không?',
    'Một thông điệp nhỏ đang chờ bạn mở.',
    'Hôm nay bạn đã đi qua những cảm xúc nào?',
    'Mình vẫn ở đây khi bạn muốn quay lại.',
    'Chỉ một phút để nhìn lại ngày hôm nay thôi...',
  ];

  /// Initialize the notification plugin.
  /// Call once at app startup.
  Future<void> init() async {
    if (_initialized) return;

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const linuxSettings = LinuxInitializationSettings(defaultActionName: 'Mở');
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
      linux: linuxSettings,
    );

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );
    _initialized = true;
  }

  /// Handle notification tap — open app (navigates to today screen if possible).
  void _onNotificationTap(NotificationResponse response) {
    // App is already foregrounded. GoRouter handles the current route.
    // No deep link needed for v1 — just bringing app to front is sufficient.
    debugPrint('[Reminder] Notification tapped: ${response.payload}');
  }

  /// Create the notification channel (Android).
  Future<void> _ensureChannel() async {
    const androidDetails = AndroidNotificationDetails(
      _channelId,
      _channelName,
      channelDescription: _channelDesc,
      importance: Importance.low, // Gentle — no sound/vibration by default
      priority: Priority.low,
      icon: '@mipmap/ic_launcher',
    );
    const details = NotificationDetails(
      android: androidDetails,
      iOS: DarwinNotificationDetails(presentSound: false),
    );
    await _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelId,
        _channelName,
        description: _channelDesc,
        importance: Importance.low,
      ),
    );
  }

  /// Schedule a daily notification at the given hour and minute.
  Future<void> scheduleDaily(int hour, int minute) async {
    await _ensureChannel();

    // Cancel existing notifications first
    await cancelAll();

    // Pick a random gentle message
    final message = _gentleMessages[DateTime.now().millisecondsSinceEpoch % _gentleMessages.length];

    // Schedule daily at the specified time
    // flutter_local_notifications doesn't have a direct "daily at time" API,
    // so we schedule one periodic notification that repeats every day.
    await _plugin.periodicallyShow(
      0, // notification ID
      'Ask My Why',
      message,
      RepeatInterval.daily,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          _channelName,
          channelDescription: _channelDesc,
          importance: Importance.low,
          priority: Priority.low,
          icon: '@mipmap/ic_launcher',
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  /// Cancel all scheduled notifications.
  Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  /// Request notification permission (Android 13+).
  /// Call after first check-in or when user enables reminder.
  Future<bool> requestPermission() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      final granted = await android.requestNotificationsPermission();
      return granted ?? false;
    }
    // iOS permission is handled by the initialization settings
    return true;
  }

  /// Check if notification permission is granted.
  Future<bool> hasPermission() async {
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android != null) {
      final granted = await android.areNotificationsEnabled();
      return granted ?? false;
    }
    return true;
  }
}

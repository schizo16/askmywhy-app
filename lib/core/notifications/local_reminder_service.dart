import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz_data;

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

  static const String _waterChannelId = 'daily_water';
  static const String _waterChannelName = 'Nhắc uống nước';
  static const String _waterChannelDesc = 'Nhắc nhẹ mỗi 2 giờ để uống nước';

  static const String _sleepChannelId = 'sleep_winddown';
  static const String _sleepChannelName = 'Chuẩn bị ngủ';
  static const String _sleepChannelDesc = 'Nhắc nhẹ để chuẩn bị đi ngủ';

  // Notification ID ranges
  static const int _ritualId = 0;
  static const int _sleepId = 200;
  static const int _waterIdBase = 100;

  /// Mood-first reminder copy — gentle, no guilt, no streak pressure.
  static const List<String> _gentleMessages = [
    'Hôm nay bạn đang thấy thế nào?',
    'Mở Ask My Why để check-in một chút với mình.',
    'Một phút để ghi nhận cảm xúc hôm nay.',
    'Cảm xúc của bạn hôm nay là gì?',
    'Mình vẫn ở đây khi bạn muốn quay lại.',
  ];

  static const List<String> _waterMessages = [
    'Dừng lại một chút. Uống vài ngụm nước nhé.',
    'Nhấp một ngụm nước — cơ thể bạn đang cần đó.',
    'Một ngụm nước nhỏ cũng tính. Hãy uống nhé.',
    'Cơ thể của bạn — hãy cho nó một chút nước.',
  ];

  /// Initialize the notification plugin.
  /// Call once at app startup.
  Future<void> init() async {
    if (_initialized) return;

    // Initialize timezone data (for zonedSchedule)
    tz_data.initializeTimeZones();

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

  /// Schedule a daily ritual notification at the given hour and minute.
  Future<void> scheduleDaily(int hour, int minute) async {
    if (kIsWeb) return; // Not supported on web
    try {
      await _ensureChannel();
      await _plugin.cancel(_ritualId);

      final now = DateTime.now();
      var scheduled = DateTime(now.year, now.month, now.day, hour, minute);
      if (scheduled.isBefore(now)) {
        scheduled = scheduled.add(const Duration(days: 1));
      }

      final message = _gentleMessages[DateTime.now().millisecondsSinceEpoch % _gentleMessages.length];

      await _plugin.zonedSchedule(
        _ritualId,
        'Mở Ask My Why để check-in một chút với mình.',
        message,
        tz.TZDateTime.from(scheduled, tz.local),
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
        matchDateTimeComponents: DateTimeComponents.time,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (e) {
      debugPrint('[RitualReminder] Schedule error: $e');
    }
  }

  /// Cancel the daily ritual reminder only (not water or sleep).
  Future<void> cancelRitualReminder() async {
    await _plugin.cancel(_ritualId);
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

  // ─── Water Reminders ──────────────────────────────────────

  /// Schedule water reminders every 2 hours for the rest of the day.
  /// Each gets a unique ID (_waterIdBase + hour) so they can be cancelled individually.
  Future<void> scheduleWaterReminders() async {
    if (kIsWeb) return; // Not supported on web
    try {
      await _ensureWaterChannel();

      final now = DateTime.now();
      final startHour = now.hour + 1;
      final endHour = 22; // Stop at 10 PM

      for (var hour = startHour; hour <= endHour; hour += 2) {
        final id = _waterIdBase + hour;
        final message = _waterMessages[hour % _waterMessages.length];

        // Schedule at this hour today
        final scheduledDate = DateTime(now.year, now.month, now.day, hour, 0);
        if (scheduledDate.isBefore(now)) continue;

        await _plugin.zonedSchedule(
          id,
          'Nhắc uống nước',
          message,
          tz.TZDateTime.from(scheduledDate, tz.local),
          const NotificationDetails(
            android: AndroidNotificationDetails(
              _waterChannelId,
              _waterChannelName,
              channelDescription: _waterChannelDesc,
              importance: Importance.low,
              priority: Priority.low,
              icon: '@mipmap/ic_launcher',
            ),
          ),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
          payload: 'water_$hour',
          androidAllowWhileIdle: true,
        );
      }
    } catch (e) {
      debugPrint('[WaterReminder] Schedule error: $e');
    }
  }

  /// Cancel all water reminders.
  Future<void> cancelWaterReminders() async {
    for (var hour = 6; hour <= 22; hour += 2) {
      await _plugin.cancel(_waterIdBase + hour);
    }
  }

  // ─── Sleep Wind-down Reminder ─────────────────────────────

  Future<void> _ensureSleepChannel() async {
    await _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(
      const AndroidNotificationChannel(
        _sleepChannelId,
        _sleepChannelName,
        description: _sleepChannelDesc,
        importance: Importance.low,
      ),
    );
  }

  /// Schedule a nightly sleep wind-down reminder at the given time.
  Future<void> scheduleSleepReminder(int hour, int minute) async {
    if (kIsWeb) return;
    try {
      await _ensureSleepChannel();
      await _plugin.cancel(_sleepId);

      final now = DateTime.now();
      var scheduled = DateTime(now.year, now.month, now.day, hour, minute);
      if (scheduled.isBefore(now)) {
        scheduled = scheduled.add(const Duration(days: 1));
      }

      await _plugin.zonedSchedule(
        _sleepId,
        'Chuẩn bị ngủ',
        'Đến lúc để ngày hôm nay nhẹ xuống một chút.',
        tz.TZDateTime.from(scheduled, tz.local),
        const NotificationDetails(
          android: AndroidNotificationDetails(
            _sleepChannelId,
            _sleepChannelName,
            channelDescription: _sleepChannelDesc,
            importance: Importance.low,
            priority: Priority.low,
            icon: '@mipmap/ic_launcher',
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
        payload: 'sleep_winddown',
      );
    } catch (e) {
      debugPrint('[SleepReminder] Schedule error: $e');
    }
  }

  /// Cancel the sleep wind-down reminder.
  Future<void> cancelSleepReminder() async {
    await _plugin.cancel(_sleepId);
  }

  Future<void> _ensureWaterChannel() async {
    const androidDetails = AndroidNotificationDetails(
      _waterChannelId,
      _waterChannelName,
      channelDescription: _waterChannelDesc,
      importance: Importance.low,
      priority: Priority.low,
      icon: '@mipmap/ic_launcher',
    );
    await _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(
      const AndroidNotificationChannel(
        _waterChannelId,
        _waterChannelName,
        description: _waterChannelDesc,
        importance: Importance.low,
      ),
    );
  }

  /// Inactivity-aware notification candidates.
  /// Returns gentle reminders when user hasn't checked in for 2+ days.
  static List<String> inactivityCandidates() {
    return [
      'Mấy hôm rồi mình chưa gặp bạn. Hôm nay chỉ cần chọn một cảm xúc thôi.',
      'Hôm nay bạn đang thấy thế nào?',
      'Mình có một gợi ý nhỏ cho hôm nay.',
    ];
  }

  /// Returns true if the last check-in was 2 or more days ago.
  static bool shouldSendInactivityNudge(DateTime? lastCheckinDate) {
    if (lastCheckinDate == null) return false;
    return DateTime.now().difference(lastCheckinDate).inDays >= 2;
  }
}

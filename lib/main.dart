import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'app/app.dart';
import 'core/network/api_client.dart';
import 'core/storage/local_storage.dart';
import 'core/notifications/local_reminder_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock orientation to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize locale data for DateFormat (vi, en)
  await initializeDateFormatting('vi');
  await initializeDateFormatting('en');

  // Initialize storage
  final storage = await LocalStorage.getInstance();

  // Initialize API client
  final apiClient = ApiClient();

  // Initialize local notification service
  await LocalReminderService().init();

  runApp(
    AskMyWhyApp(
      storage: storage,
      apiClient: apiClient,
    ),
  );
}

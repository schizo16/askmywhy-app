import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'app/app.dart';
import 'core/network/api_client.dart';
import 'core/storage/local_storage.dart';
import 'core/notifications/local_reminder_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final storage = await LocalStorage.getInstance();
  final apiClient = ApiClient();

  runApp(
    AskMyWhyApp(
      storage: storage,
      apiClient: apiClient,
    ),
  );

  // Defer non-critical init to after first frame
  WidgetsBinding.instance.addPostFrameCallback((_) {
    initializeDateFormatting('vi');
    initializeDateFormatting('en');
    LocalReminderService().init();
  });
}

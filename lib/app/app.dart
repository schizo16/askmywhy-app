import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/network/api_client.dart';
import '../core/storage/local_storage.dart';
import '../core/auth/auth_state.dart';
import '../core/theme/app_theme.dart';
import '../features/tarot/data/tarot_service.dart';
import '../features/profile/data/profile_service.dart';
import '../features/attendance/data/attendance_service.dart';
import 'router.dart';

/// Root app widget — provides services to the widget tree.
class AskMyWhyApp extends StatelessWidget {
  final LocalStorage storage;
  final ApiClient apiClient;

  const AskMyWhyApp({
    super.key,
    required this.storage,
    required this.apiClient,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider.value(value: storage),
        Provider.value(value: apiClient),
        ChangeNotifierProvider(create: (_) => AuthState(apiClient, storage)),
        Provider(create: (_) => TarotService(apiClient)),
        Provider(create: (_) => ProfileService(apiClient)),
        Provider(create: (_) => AttendanceService(apiClient)),
      ],
      child: MaterialApp.router(
        title: 'Ask My Why',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.dark,
        routerConfig: createRouter(storage),
      ),
    );
  }
}

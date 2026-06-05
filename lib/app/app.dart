import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/network/api_client.dart';
import '../core/storage/local_storage.dart';
import '../core/auth/auth_state.dart';
import '../core/theme/app_theme.dart';
import '../features/tarot/data/tarot_service.dart';
import '../features/profile/data/profile_service.dart';
import '../features/attendance/data/attendance_service.dart';
import '../features/mood_checkin/data/mood_sync_service.dart';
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
      child: _AuthSyncGate(
        child: MaterialApp.router(
          title: 'Ask My Why',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: ThemeMode.dark,
          routerConfig: createRouter(storage),
        ),
      ),
    );
  }
}

/// Triggers pending mood sync when auth state becomes available.
class _AuthSyncGate extends StatefulWidget {
  final Widget child;
  const _AuthSyncGate({required this.child});

  @override
  State<_AuthSyncGate> createState() => _AuthSyncGateState();
}

class _AuthSyncGateState extends State<_AuthSyncGate> {
  bool _synced = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_synced) {
      final auth = context.read<AuthState>();
      if (auth.sessionRestored && auth.canCallApi) {
        _syncPending();
      }
      // Listen for future auth changes (e.g., login)
      auth.addListener(_onAuthChanged);
    }
  }

  void _onAuthChanged() {
    if (_synced) return;
    final auth = context.read<AuthState>();
    if (auth.canCallApi) {
      _syncPending();
    }
  }

  void _syncPending() async {
    _synced = true;
    final storage = context.read<LocalStorage>();
    final api = context.read<ApiClient>();
    await MoodSyncHelper.triggerPendingSync(storage, api);
  }

  @override
  void dispose() {
    // We can't easily remove the listener without storing reference
    // but it's fine since the widget lives for app lifetime
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/storage/local_storage.dart';
import '../core/design/design_colors.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/mood_checkin/presentation/mood_checkin_screen.dart';
import '../features/tarot/presentation/daily_tarot_screen.dart';
import '../features/tarot/presentation/tarot_topics_screen.dart';
import '../features/tarot/presentation/tarot_topic_reading_screen.dart';
import '../features/calm/presentation/breathing_screen.dart';
import '../features/calm/presentation/grounding_screen.dart';
import '../features/calm/presentation/body_scan_screen.dart';
import '../features/insight/presentation/mood_calendar_screen.dart';
import '../features/insight/presentation/weekly_insight_screen.dart';
import '../features/relationship_reflection/presentation/reflection_screen.dart';
import '../features/tarot/domain/tarot_topic.dart';
import '../features/settings/presentation/sensory_settings_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/composite_chart/presentation/entry_screen.dart';
import '../features/composite_chart/presentation/birth_input_screen.dart';
import '../features/composite_chart/presentation/result_screen.dart';
import '../features/composite_chart/domain/birth_profile.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/reflect/presentation/reflect_hub_screen.dart';
import '../features/journal/presentation/journal_home_screen.dart';
import '../features/journal/presentation/journal_editor_screen.dart';
import '../features/journal/presentation/journal_detail_screen.dart';
import 'today_screen.dart';

/// Creates the app router with all routes.
GoRouter createRouter(LocalStorage storage) {
  // Verify onboarding data actually exists, not just the flag
  final hasOnboardingData = storage.isOnboardingComplete && storage.getString('onboarding_state') != null;
  return GoRouter(
    initialLocation: hasOnboardingData ? '/home' : '/onboarding',
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => OnboardingScreen(storage: storage),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const TodayScreen(),
      ),
      GoRoute(
        path: '/reflect-hub',
        builder: (context, state) => const ReflectHubScreen(),
      ),
      GoRoute(
        path: '/mood-checkin',
        builder: (context, state) => const MoodCheckinScreen(),
      ),
      GoRoute(
        path: '/daily-reading',
        builder: (context, state) => const DailyTarotScreen(),
      ),
      GoRoute(
        path: '/calm',
        builder: (context, state) => const _CalmHubScreen(),
      ),
      GoRoute(
        path: '/calm/breathing',
        builder: (context, state) => const BreathingScreen(),
      ),
      GoRoute(
        path: '/calm/grounding',
        builder: (context, state) => const GroundingScreen(),
      ),
      GoRoute(
        path: '/calm/body-scan',
        builder: (context, state) => const BodyScanScreen(),
      ),
      GoRoute(
        path: '/calendar',
        builder: (context, state) => const MoodCalendarScreen(),
      ),
      GoRoute(
        path: '/insight',
        builder: (context, state) => const WeeklyInsightScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/settings/sensory',
        builder: (context, state) => const SensorySettingsScreen(),
      ),
      GoRoute(
        path: '/relationship-reflection',
        builder: (context, state) => const RelationshipReflectionScreen(),
      ),
      GoRoute(
        path: '/tarot-topics',
        builder: (context, state) => const TarotTopicsScreen(),
      ),
      GoRoute(
        path: '/tarot-topics/reading',
        builder: (context, state) {
          final topic = state.extra as TarotTopic;
          return TarotTopicReadingScreen(topic: topic);
        },
      ),
      GoRoute(
        path: '/composite-chart',
        builder: (context, state) => const CompositeChartEntryScreen(),
      ),
      GoRoute(
        path: '/journal',
        builder: (context, state) => const JournalHomeScreen(),
      ),
      GoRoute(
        path: '/journal/new',
        builder: (context, state) => const JournalEditorScreen(),
      ),
      GoRoute(
        path: '/journal/:id',
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return JournalDetailScreen(entryId: id);
        },
      ),
      GoRoute(
        path: '/composite-chart/input',
        builder: (context, state) => const BirthInputScreen(),
      ),
      GoRoute(
        path: '/composite-chart/result',
        builder: (context, state) {
          final profile = state.extra as BirthProfile?;
          return CompositeChartResultScreen(profile: profile);
        },
      ),
    ],
  );
}

/// Simple calm hub screen to browse exercises.
class _CalmHubScreen extends StatelessWidget {
  const _CalmHubScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Thư giãn')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Chọn bài tập', style: Theme.of(context).textTheme.headlineSmall),
            SizedBox(height: 20),
            _buildModuleCard(
              context,
              icon: Icons.air,
              title: 'Thở chậm',
              subtitle: '4s hít vào - 2s giữ - 6s thở ra',
              color: DesignColors.lavenderMist,
              route: '/calm/breathing',
            ),
            SizedBox(height: 12),
            _buildModuleCard(
              context,
              icon: Icons.touch_app,
              title: 'Grounding',
              subtitle: 'Kỹ thuật 5-4-3-2-1 giác quan',
              color: DesignColors.roseAsh,
              route: '/calm/grounding',
            ),
            SizedBox(height: 12),
            _buildModuleCard(
              context,
              icon: Icons.self_improvement,
              title: 'Body Scan',
              subtitle: 'Thả lỏng từng phần cơ thể',
              color: DesignColors.softMuted,
              route: '/calm/body-scan',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModuleCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required String route,
  }) {
    return Card(
      child: ListTile(
        contentPadding: EdgeInsets.all(16),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.15),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: Theme.of(context).textTheme.titleMedium),
        subtitle: Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
        trailing: Icon(Icons.chevron_right),
        onTap: () => context.push(route),
      ),
    );
  }
}

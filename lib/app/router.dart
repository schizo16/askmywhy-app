import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/utils/navigation_utils.dart';
import '../core/storage/local_storage.dart';
import '../core/design/design_colors.dart';
import '../core/design/design_spacing.dart';
import '../core/design/design_radius.dart';
import '../core/design/design_typography.dart';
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
import '../features/care_hub/presentation/care_hub_screen.dart';
import '../features/daily_care/presentation/daily_care_screen.dart';
import '../features/sleep_winddown/presentation/sleep_winddown_screen.dart';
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
        path: '/care-hub',
        builder: (context, state) => const CareHubScreen(),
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
        path: '/daily-care',
        builder: (context, state) => const DailyCareScreen(),
      ),
      GoRoute(
        path: '/sleep-winddown',
        builder: (context, state) => const SleepWinddownScreen(),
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

/// Calm hub with Warm Lunar surface cards.
class _CalmHubScreen extends StatelessWidget {
  const _CalmHubScreen();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: DesignColors.deepAubergine,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: Text('Thư giãn', style: DesignTypography.title),
          leading: GestureDetector(
            onTap: () => context.safePop(),
            child: Icon(Icons.close, color: DesignColors.softMuted, size: 22),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(DesignSpacing.screen),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Chọn một cách nhẹ để đưa cơ thể quay lại hiện tại.',
                style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5),
              ),
              SizedBox(height: DesignSpacing.xxl),
              _moduleCard(context,
                icon: Icons.air,
                title: 'Thở chậm',
                subtitle: '4s hít vào - 2s giữ - 6s thở ra',
                color: DesignColors.lavenderMist,
                route: '/calm/breathing',
              ),
              SizedBox(height: DesignSpacing.md),
              _moduleCard(context,
                icon: Icons.touch_app,
                title: 'Grounding',
                subtitle: 'Kỹ thuật 5-4-3-2-1 giác quan',
                color: DesignColors.roseAsh,
                route: '/calm/grounding',
              ),
              SizedBox(height: DesignSpacing.md),
              _moduleCard(context,
                icon: Icons.self_improvement,
                title: 'Body Scan',
                subtitle: 'Thả lỏng từng phần cơ thể',
                color: DesignColors.softMuted,
                route: '/calm/body-scan',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _moduleCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required String route,
  }) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(DesignSpacing.lg),
        decoration: BoxDecoration(
          color: DesignColors.plumTaupe,
          borderRadius: BorderRadius.circular(DesignRadius.md),
          border: Border.all(color: DesignColors.softBorder),
        ),
        child: Row(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(DesignRadius.sm),
              border: Border.all(color: color.withValues(alpha: 0.25)),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          SizedBox(width: DesignSpacing.md),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
              SizedBox(height: 4),
              Text(subtitle,
                style: TextStyle(fontSize: 12, color: DesignColors.softMuted)),
            ]),
          ),
          Icon(Icons.chevron_right, color: DesignColors.softMuted.withValues(alpha: 0.5), size: 18),
        ]),
      ),
    );
  }
}

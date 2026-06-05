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
import '../features/mock_tools/mock_tool_screen.dart';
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
      GoRoute(
        path: '/soundscape',
        builder: (context, state) => const MockToolScreen(route: '/soundscape'),
      ),
      GoRoute(
        path: '/one-minute-reset',
        builder: (context, state) => const MockToolScreen(route: '/one-minute-reset'),
      ),
      GoRoute(
        path: '/eye-rest',
        builder: (context, state) => const MockToolScreen(route: '/eye-rest'),
      ),
      GoRoute(
        path: '/quick-untangle',
        builder: (context, state) => const MockToolScreen(route: '/quick-untangle'),
      ),
      GoRoute(
        path: '/stress-reset',
        builder: (context, state) => const MockToolScreen(route: '/stress-reset'),
      ),
      GoRoute(
        path: '/energy-boost',
        builder: (context, state) => const MockToolScreen(route: '/energy-boost'),
      ),
      GoRoute(
        path: '/message-pause',
        builder: (context, state) => const MockToolScreen(route: '/message-pause'),
      ),
      GoRoute(
        path: '/morning-ritual',
        builder: (context, state) => const MockToolScreen(route: '/morning-ritual'),
      ),
      GoRoute(
        path: '/lunar-day',
        builder: (context, state) => const MockToolScreen(route: '/lunar-day'),
      ),
      GoRoute(
        path: '/daily-horoscope',
        builder: (context, state) => const MockToolScreen(route: '/daily-horoscope'),
      ),
      GoRoute(
        path: '/bazi-preview',
        builder: (context, state) => const MockToolScreen(route: '/bazi-preview'),
      ),
      GoRoute(
        path: '/daily-symbols',
        builder: (context, state) => const MockToolScreen(route: '/daily-symbols'),
      ),
      GoRoute(
        path: '/self-question-pack',
        builder: (context, state) => const MockToolScreen(route: '/self-question-pack'),
      ),
      GoRoute(
        path: '/soft-personality-test',
        builder: (context, state) => const MockToolScreen(route: '/soft-personality-test'),
      ),
      GoRoute(
        path: '/focus-advice',
        builder: (context, state) => const MockToolScreen(route: '/focus-advice'),
      ),
      GoRoute(
        path: '/letter-to-self',
        builder: (context, state) => const MockToolScreen(route: '/letter-to-self'),
      ),
      GoRoute(
        path: '/love-language-mini',
        builder: (context, state) => const MockToolScreen(route: '/love-language-mini'),
      ),
      GoRoute(
        path: '/boundaries',
        builder: (context, state) => const MockToolScreen(route: '/boundaries'),
      ),
      GoRoute(
        path: '/decision-helper',
        builder: (context, state) => const MockToolScreen(route: '/decision-helper'),
      ),
      GoRoute(
        path: '/inner-child',
        builder: (context, state) => const MockToolScreen(route: '/inner-child'),
      ),
      GoRoute(
        path: '/shadow-prompt',
        builder: (context, state) => const MockToolScreen(route: '/shadow-prompt'),
      ),
      GoRoute(
        path: '/dream-journal',
        builder: (context, state) => const MockToolScreen(route: '/dream-journal'),
      ),
      GoRoute(
        path: '/mood-pattern-preview',
        builder: (context, state) => const MockToolScreen(route: '/mood-pattern-preview'),
      ),
      GoRoute(
        path: '/recommendation-history',
        builder: (context, state) => const MockToolScreen(route: '/recommendation-history'),
      ),
      GoRoute(
        path: '/emotion-map',
        builder: (context, state) => const MockToolScreen(route: '/emotion-map'),
      ),
      GoRoute(
        path: '/trigger-tracker',
        builder: (context, state) => const MockToolScreen(route: '/trigger-tracker'),
      ),
      GoRoute(
        path: '/energy-timeline',
        builder: (context, state) => const MockToolScreen(route: '/energy-timeline'),
      ),
      GoRoute(
        path: '/care-score',
        builder: (context, state) => const MockToolScreen(route: '/care-score'),
      ),
      GoRoute(
        path: '/emotional-profile',
        builder: (context, state) => const MockToolScreen(route: '/emotional-profile'),
      ),
      GoRoute(
        path: '/saved-cards',
        builder: (context, state) => const MockToolScreen(route: '/saved-cards'),
      ),
      GoRoute(
        path: '/vibe-settings',
        builder: (context, state) => const MockToolScreen(route: '/vibe-settings'),
      ),
      GoRoute(
        path: '/privacy-center',
        builder: (context, state) => const MockToolScreen(route: '/privacy-center'),
      ),
      GoRoute(
        path: '/mood-cookie',
        builder: (context, state) => const MockToolScreen(route: '/mood-cookie'),
      ),
      GoRoute(
        path: '/time-capsule',
        builder: (context, state) => const MockToolScreen(route: '/time-capsule'),
      ),
      GoRoute(
        path: '/virtual-altar',
        builder: (context, state) => const MockToolScreen(route: '/virtual-altar'),
      ),
      GoRoute(
        path: '/gratitude-wheel',
        builder: (context, state) => const MockToolScreen(route: '/gratitude-wheel'),
      ),
      GoRoute(
        path: '/echo-chamber',
        builder: (context, state) => const MockToolScreen(route: '/echo-chamber'),
      ),
      GoRoute(
        path: '/mood-constellation',
        builder: (context, state) => const MockToolScreen(route: '/mood-constellation'),
      ),
      GoRoute(
        path: '/affirmation-mirror',
        builder: (context, state) => const MockToolScreen(route: '/affirmation-mirror'),
      ),
      GoRoute(
        path: '/mood-forecast',
        builder: (context, state) => const MockToolScreen(route: '/mood-forecast'),
      ),
      GoRoute(
        path: '/tea-ritual',
        builder: (context, state) => const MockToolScreen(route: '/tea-ritual'),
      ),
      GoRoute(
        path: '/tomorrow-glimpse',
        builder: (context, state) => const MockToolScreen(route: '/tomorrow-glimpse'),
      ),
      GoRoute(
        path: '/random-kindness',
        builder: (context, state) => const MockToolScreen(route: '/random-kindness'),
      ),
      GoRoute(
        path: '/digital-pet',
        builder: (context, state) => const MockToolScreen(route: '/digital-pet'),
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

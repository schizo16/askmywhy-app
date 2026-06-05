import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design/design_colors.dart';
import 'mock_tool_model.dart';

const _cardBg = Color(0x12FFFFFF);
const _cardBorder = Color(0x10FFFFFF);

class MockToolCard extends StatelessWidget {
  final MockTool tool;
  const MockToolCard({super.key, required this.tool});

  @override
  Widget build(BuildContext context) {
    final icon = _iconFor(tool.iconKey);
    return GestureDetector(
      onTap: () => context.push(tool.route),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: _cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _cardBorder, width: 0.5),
        ),
        child: Row(children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: DesignColors.lavenderMist.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: DesignColors.lavenderMist.withValues(alpha: 0.8), size: 20),
          ),
          SizedBox(width: 14),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(tool.title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
            SizedBox(height: 3),
            Text(tool.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: DesignColors.softMuted.withValues(alpha: 0.8), height: 1.4)),
          ])),
          Icon(Icons.chevron_right_rounded, color: DesignColors.softMuted.withValues(alpha: 0.35), size: 18),
        ]),
      ),
    );
  }

  IconData _iconFor(String key) {
    switch (key) {
      case 'headphones': return Icons.headphones;
      case 'timer': return Icons.timer_outlined;
      case 'visibility': return Icons.visibility_outlined;
      case 'psychology': return Icons.psychology_outlined;
      case 'healing': return Icons.healing_outlined;
      case 'bolt': return Icons.bolt_outlined;
      case 'chat_bubble_outline': return Icons.chat_bubble_outline;
      case 'wb_sunny': return Icons.wb_sunny_outlined;
      case 'nights_stay': return Icons.nights_stay_outlined;
      case 'star': return Icons.star_outline;
      case 'balance': return Icons.balance_outlined;
      case 'palette': return Icons.palette_outlined;
      case 'help_outline': return Icons.help_outline;
      case 'lightbulb_outline': return Icons.lightbulb_outline;
      case 'school': return Icons.school_outlined;
      case 'edit_note': return Icons.edit_note_rounded;
      case 'favorite': return Icons.favorite_outline;
      case 'shield': return Icons.shield_outlined;
      case 'trip_origin': return Icons.trip_origin_outlined;
      case 'child_care': return Icons.child_care_outlined;
      case 'contrast': return Icons.contrast_outlined;
      case 'dark_mode': return Icons.dark_mode_outlined;
      case 'timeline': return Icons.timeline_outlined;
      case 'history': return Icons.history;
      case 'map': return Icons.map_outlined;
      case 'track_changes': return Icons.track_changes_outlined;
      case 'show_chart': return Icons.show_chart_outlined;
      case 'scoreboard': return Icons.scoreboard_outlined;
      case 'personality': return Icons.psychology_alt_outlined;
      case 'bookmark': return Icons.bookmark_outline;
      case 'security': return Icons.security_outlined;
      case 'bakery_dining': return Icons.bakery_dining_outlined;
      case 'hourglass_empty': return Icons.hourglass_empty_rounded;
      case 'temple_buddhist': return Icons.temple_buddhist_outlined;
      case 'casino': return Icons.casino_outlined;
      case 'surround_sound': return Icons.surround_sound_rounded;
      case 'face': return Icons.face_retouching_natural_rounded;
      case 'cloud': return Icons.cloud_outlined;
      case 'coffee': return Icons.coffee_outlined;
      case 'wb_twilight': return Icons.wb_twilight_outlined;
      case 'volunteer_activism': return Icons.volunteer_activism_rounded;
      case 'pets': return Icons.pets_rounded;
      default: return Icons.spa_outlined;
    }
  }
}

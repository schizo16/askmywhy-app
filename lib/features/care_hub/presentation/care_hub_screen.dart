import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../shared/components/mystic_components.dart';
import '../../../mock_tools/mock_tool_card.dart';
import '../../../mock_tools/mock_tool_data.dart';

const _glassBg = Color(0x12FFFFFF);
const _glassBorder = Color(0x10FFFFFF);

class CareHubScreen extends StatelessWidget {
  const CareHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MysticBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: CustomScrollView(slivers: [
            SliverToBoxAdapter(child: SizedBox(height: 12)),
            SliverToBoxAdapter(child: _header()),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(20, 0, 20, 40),
              sliver: SliverList(delegate: SliverChildListDelegate([
                SizedBox(height: 24),
                _glassTile(context, Icons.air, 'Thở chậm', '1 phút theo nhịp dẫn.', '/calm/breathing'),
                SizedBox(height: 10),
                _glassTile(context, Icons.touch_app, 'Grounding', '5-4-3-2-1 quay về hiện tại.', '/calm/grounding'),
                SizedBox(height: 10),
                _glassTile(context, Icons.accessibility_new, 'Body scan', 'Thả lỏng từng phần cơ thể.', '/calm/body-scan'),
                SizedBox(height: 10),
                _glassTile(context, Icons.water_drop_outlined, 'Chăm mình hôm nay', 'Uống nước và vài điều nhỏ.', '/daily-care'),
                SizedBox(height: 10),
                _glassTile(context, Icons.nightlight_round, 'Chuẩn bị ngủ', 'Tắt bớt tiếng ồn trong đầu.', '/sleep-winddown'),
                SizedBox(height: 28),
                _sectionLabel('Thêm công cụ chăm mình'),
                SizedBox(height: 10),
                ...mockToolsForCategory('Chăm mình').map((tool) => Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: MockToolCard(tool: tool),
                )),
              ])),
            ),
          ]),
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Row(children: [
        Container(
          width: 64, height: 64,
          decoration: BoxDecoration(
            color: const Color(0x18E8DEF8),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x18E8DEF8), width: 0.5),
          ),
          child: Icon(Icons.spa_rounded, color: DesignColors.lavenderMist, size: 30),
        ),
        SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Chăm mình', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
          SizedBox(height: 4),
          Text('Một vài cách nhẹ để đưa cơ thể và cảm xúc quay lại hiện tại.',
            style: TextStyle(fontSize: 13, color: DesignColors.softMuted)),
        ])),
      ]),
    );
  }

  Widget _glassTile(BuildContext context, IconData icon, String title, String subtitle, String route) {
    return GestureDetector(
      onTap: () => context.push(route),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: _glassBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: _glassBorder, width: 0.5),
        ),
        child: Row(children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              color: DesignColors.lavenderMist.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: DesignColors.lavenderMist.withValues(alpha: 0.8), size: 22),
          ),
          SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
              SizedBox(height: 4),
              Text(subtitle, style: TextStyle(fontSize: 12, color: DesignColors.softMuted, height: 1.4)),
            ]),
          ),
          Icon(Icons.chevron_right_rounded, color: DesignColors.softMuted.withValues(alpha: 0.35), size: 18),
        ]),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4),
      child: Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: DesignColors.lavenderMist.withValues(alpha: 0.6), letterSpacing: 0.6)),
    );
  }
}

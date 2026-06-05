import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/design/design_colors.dart';
import '../../../core/design/design_spacing.dart';
import '../../../shared/components/mystic_components.dart';
import '../../../mock_tools/mock_tool_card.dart';
import '../../../mock_tools/mock_tool_data.dart';

const _glassBg = Color(0x12FFFFFF);
const _glassBorder = Color(0x10FFFFFF);

class ReflectHubScreen extends StatelessWidget {
  const ReflectHubScreen({super.key});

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
                _glassTile(context, Icons.auto_stories_rounded, 'Tarot hằng ngày', 'Mở thông điệp dành riêng cho hôm nay.', '/daily-reading'),
                SizedBox(height: 10),
                _glassTile(context, Icons.favorite_outline_rounded, 'Thấu hiểu kết nối', 'Quiz ngắn để nhìn lại cách bạn yêu, kỳ vọng và giao tiếp.', '/relationship-reflection'),
                SizedBox(height: 10),
                _glassTile(context, Icons.auto_stories_rounded, 'Tarot theo chủ đề', 'Rút một lá bài như một biểu tượng phản tư.', '/tarot-topics'),
                SizedBox(height: 10),
                _glassTile(context, Icons.auto_awesome, 'Lá số tổng hợp', 'Một bản đồ biểu tượng từ thông tin sinh của bạn.', '/composite-chart'),
                SizedBox(height: 10),
                _glassTile(context, Icons.edit_note_rounded, 'Nhật ký phản tư', 'Ghi lại một vài dòng để giữ lại điều bạn vừa nhận ra.', '/journal'),
                SizedBox(height: 28),
                _sectionLabel('Sáng tạo & Độc lạ'),
                SizedBox(height: 10),
                ...mockToolsForCategory('Sáng tạo').map((tool) => Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: MockToolCard(tool: tool),
                )),
                SizedBox(height: 28),
                _sectionLabel('Xem sâu hơn'),
                SizedBox(height: 10),
                ...mockToolsForCategory('Khám phá').map((tool) => Padding(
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
          child: Icon(Icons.psychology_rounded, color: DesignColors.lavenderMist, size: 30),
        ),
        SizedBox(width: 16),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Khám phá', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: DesignColors.warmIvory)),
          SizedBox(height: 4),
          Text('Chọn một cách nhẹ để nhìn lại mình sâu hơn.',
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

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/design/design_colors.dart';
import '../../core/design/design_spacing.dart';
import '../../core/design/design_typography.dart';
import '../../shared/components/mystic_components.dart';
import 'mock_tool_model.dart';
import 'mock_tool_data.dart';

const _gBg = Color(0x12FFFFFF);
const _gBorder = Color(0x10FFFFFF);
const _cBg = Color(0x14E8DEF8);
const _cBorder = Color(0x18E8DEF8);
const _sBg = Color(0x18EEE1D6);
const _sBorder = Color(0x2EEEE1D6);

class MockToolScreen extends StatelessWidget {
  final String route;
  const MockToolScreen({super.key, required this.route});

  @override
  Widget build(BuildContext context) {
    final tool = allMockTools.firstWhere((t) => t.route == route, orElse: () => allMockTools.first);
    switch (tool.variant) {
      case MockToolVariant.quiz: return _QShell(tool: tool);
      case MockToolVariant.writing: return _WShell(tool: tool);
      case MockToolVariant.picker: return _PShell(tool: tool);
      case MockToolVariant.spin: return _SpinShell(tool: tool);
      case MockToolVariant.reveal: return _RevShell(tool: tool);
      case MockToolVariant.standard:
        if (tool.checklist != null) return _CShell(tool: tool);
        return _SShell(tool: tool);
    }
  }
}

Widget _head(String t, String s) => SliverToBoxAdapter(child: Padding(padding: EdgeInsets.fromLTRB(20, 44, 20, 0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t, style: DesignTypography.heading.copyWith(fontSize: 27)), SizedBox(height: 10), Text(s, style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5))])));
Widget _lbl(String l) => Padding(padding: EdgeInsets.only(bottom: 10), child: Text(l, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: DesignColors.lavenderMist.withValues(alpha: 0.7), letterSpacing: 0.5)));
Widget _dot() => Container(width: 5, height: 5, decoration: BoxDecoration(color: DesignColors.lavenderMist.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(3)));
Widget _gc({required Widget c, bool hl = false}) => Container(width: double.infinity, padding: EdgeInsets.all(18), margin: EdgeInsets.only(bottom: 12), decoration: BoxDecoration(color: hl ? _cBg : _gBg, borderRadius: BorderRadius.circular(20), border: Border.all(color: hl ? _cBorder : _gBorder, width: 0.5), boxShadow: hl ? [BoxShadow(color: DesignColors.lavenderMist.withValues(alpha: 0.04), blurRadius: 12, offset: Offset(0, 2))] : null), child: c);

Widget _sSec(MockSection s) => _gc(c: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
  Row(children: [_dot(), SizedBox(width: 10), Text(s.title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: DesignColors.lavenderMist))]),
  SizedBox(height: 12), Text(s.body, style: DesignTypography.body.copyWith(height: 1.7)),
  if (s.highlight != null) ...[SizedBox(height: 10), Container(padding: EdgeInsets.all(14), decoration: BoxDecoration(color: _cBg, borderRadius: BorderRadius.circular(14)), child: Text(s.highlight!, style: DesignTypography.bodySmall.copyWith(color: DesignColors.lavenderMist, fontStyle: FontStyle.italic, height: 1.5)))],
]));

Widget _chip(String l, bool sel, VoidCallback t) => GestureDetector(
  onTap: t,
  child: AnimatedContainer(
    duration: Duration(milliseconds: 200), padding: EdgeInsets.symmetric(horizontal: 18, vertical: 14), margin: EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(color: sel ? _sBg : _gBg, borderRadius: BorderRadius.circular(16), border: Border.all(color: sel ? _sBorder : _gBorder, width: 0.5)),
    child: Row(children: [
      AnimatedContainer(duration: Duration(milliseconds: 200), width: 20, height: 20, decoration: BoxDecoration(shape: BoxShape.circle, color: sel ? DesignColors.pearlCTA.withValues(alpha: 0.2) : Colors.transparent, border: Border.all(color: sel ? DesignColors.pearlCTA : DesignColors.softMuted.withValues(alpha: 0.4), width: sel ? 2 : 1.5)), child: sel ? Icon(Icons.check_rounded, color: DesignColors.pearlCTA, size: 12) : null),
      SizedBox(width: 14), Expanded(child: Text(l, style: TextStyle(fontSize: 15, color: sel ? DesignColors.pearlCTA : DesignColors.mutedBeige, fontWeight: sel ? FontWeight.w600 : FontWeight.w400))),
    ]),
  ),
);

Widget _done(String title, String body, bool care) {
  final a = care ? DesignColors.moodPeaceful : DesignColors.pearlCTA;
  return Container(width: double.infinity, padding: EdgeInsets.all(28), margin: EdgeInsets.only(bottom: 12), decoration: BoxDecoration(color: a.withValues(alpha: 0.06), borderRadius: BorderRadius.circular(24), border: Border.all(color: a.withValues(alpha: 0.12), width: 0.5)), child: Column(children: [
    Container(width: 48, height: 48, decoration: BoxDecoration(color: a.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(16)), child: Icon(care ? Icons.check_circle_rounded : Icons.auto_awesome, color: a, size: 24)),
    SizedBox(height: 16), Text(title, style: DesignTypography.body.copyWith(fontSize: 17, fontWeight: FontWeight.w600, color: DesignColors.warmIvory), textAlign: TextAlign.center),
    SizedBox(height: 8), Text(body, style: DesignTypography.bodySmall.copyWith(color: DesignColors.mutedBeige, fontStyle: FontStyle.italic, height: 1.5), textAlign: TextAlign.center),
    SizedBox(height: 16), Container(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8), decoration: BoxDecoration(color: a.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(20)), child: Text('Đã lưu vào hôm nay', style: TextStyle(fontSize: 11, color: a, fontWeight: FontWeight.w500))),
  ]));
}

// ═══ STANDARD ═══
class _SShell extends StatefulWidget { final MockTool tool; const _SShell({required this.tool}); @override State<_SShell> createState() => _SShellState(); }
class _SShellState extends State<_SShell> {
  String? _c; bool _d = false; final Set<int> _e = {};
  @override Widget build(BuildContext c) {
    final t = widget.tool; final ins = t.expandable;
    return MysticBackground(child: Scaffold(backgroundColor: Colors.transparent, body: SafeArea(child: CustomScrollView(slivers: [
      _head(t.title, t.subtitle),
      SliverPadding(padding: EdgeInsets.fromLTRB(20, 24, 20, 40), sliver: SliverList(delegate: SliverChildListDelegate([
        ...(ins ? t.sections.asMap().entries.map((x) => _exTile(x.key, x.value)) : t.sections.map((s) => _sSec(s))),
        if (!_d && t.actionChips != null && t.actionChips!.isNotEmpty) ...[SizedBox(height: 20), _lbl('Chọn một gợi ý'), ...t.actionChips!.map((x) => _chip(x, _c == x, () => setState(() { _c = x; _d = true; })))],
        if (_d) _done(t.completionTitle ?? 'Đã chọn', t.completionBody ?? _c ?? '', t.category == 'Chăm mình'),
        if (t.safetyNote != null) SafetyNote(text: t.safetyNote!),
      ]))),
    ]))));
  }
  Widget _exTile(int i, MockSection s) {
    final o = _e.contains(i);
    return GestureDetector(onTap: () => setState(() { if (o) _e.remove(i); else _e.add(i); }), child: AnimatedContainer(duration: Duration(milliseconds: 280), padding: EdgeInsets.all(18), margin: EdgeInsets.only(bottom: 12), decoration: BoxDecoration(color: o ? _cBg : _gBg, borderRadius: BorderRadius.circular(20), border: Border.all(color: o ? _cBorder : _gBorder, width: 0.5)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [AnimatedRotation(turns: o ? 0.5 : 0, duration: Duration(milliseconds: 280), child: Icon(Icons.expand_more_rounded, color: o ? DesignColors.lavenderMist : DesignColors.softMuted, size: 20)), SizedBox(width: 12), Expanded(child: Text(s.title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: o ? DesignColors.warmIvory : DesignColors.mutedBeige)))]),
      AnimatedCrossFade(
        duration: Duration(milliseconds: 300),
        crossFadeState: o ? CrossFadeState.showSecond : CrossFadeState.showFirst,
        firstChild: SizedBox.shrink(),
        secondChild: Padding(padding: EdgeInsets.only(top: 14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(s.body, style: DesignTypography.body.copyWith(height: 1.7)),
          if (s.highlight != null) ...[SizedBox(height: 10), Container(padding: EdgeInsets.all(14), decoration: BoxDecoration(color: _sBg, borderRadius: BorderRadius.circular(14)), child: Text(s.highlight!, style: DesignTypography.bodySmall.copyWith(color: DesignColors.pearlCTA, fontStyle: FontStyle.italic)))],
        ])),
      ),
    ])));
  }
}

// ═══ CHECKLIST ═══
class _CShell extends StatefulWidget { final MockTool tool; const _CShell({required this.tool}); @override State<_CShell> createState() => _CShellState(); }
class _CShellState extends State<_CShell> {
  final Set<int> _ck = {}; bool get _all => _ck.length == (widget.tool.checklist?.length ?? 0);
  @override Widget build(BuildContext c) {
    final t = widget.tool;
    return MysticBackground(child: Scaffold(backgroundColor: Colors.transparent, body: SafeArea(child: CustomScrollView(slivers: [
      _head(t.title, t.subtitle),
      SliverPadding(padding: EdgeInsets.fromLTRB(20, 24, 20, 40), sliver: SliverList(delegate: SliverChildListDelegate([
        ...t.sections.map((s) => _sSec(s)),
        if (t.checklist != null) ...[SizedBox(height: 16), _lbl('Hoàn thành từng bước'), ...t.checklist!.asMap().entries.map((e) => _ci(e.key, e.value)), SizedBox(height: 8), Text('${_ck.length}/${t.checklist!.length} bước', style: DesignTypography.caption.copyWith(color: _all ? DesignColors.moodPeaceful : DesignColors.softMuted))],
        if (_all) _done(t.completionTitle ?? 'Hoàn thành!', t.completionBody ?? '', true),
        if (t.safetyNote != null) SafetyNote(text: t.safetyNote!),
      ]))),
    ]))));
  }
  Widget _ci(int i, String l) {
    final d = _ck.contains(i);
    return GestureDetector(onTap: () => setState(() { if (d) _ck.remove(i); else _ck.add(i); }), child: AnimatedContainer(duration: Duration(milliseconds: 200), padding: EdgeInsets.all(16), margin: EdgeInsets.only(bottom: 10), decoration: BoxDecoration(color: d ? Color(0x109ED8C4) : _gBg, borderRadius: BorderRadius.circular(16), border: Border.all(color: d ? Color(0x1C9ED8C4) : _gBorder, width: 0.5)), child: Row(children: [
      AnimatedContainer(duration: Duration(milliseconds: 200), width: 22, height: 22, decoration: BoxDecoration(shape: BoxShape.circle, color: d ? DesignColors.moodPeaceful.withValues(alpha: 0.25) : Colors.transparent, border: Border.all(color: d ? DesignColors.moodPeaceful : DesignColors.softMuted.withValues(alpha: 0.4), width: d ? 2 : 1.5)), child: d ? Icon(Icons.check_rounded, color: DesignColors.moodPeaceful, size: 14) : null),
      SizedBox(width: 14), Expanded(child: Text(l, style: TextStyle(fontSize: 15, color: d ? DesignColors.moodPeaceful : DesignColors.mutedBeige, decoration: d ? TextDecoration.lineThrough : null, decorationColor: DesignColors.moodPeaceful.withValues(alpha: 0.4)))),
    ])));
  }
}

// ═══ PICKER ═══
class _PShell extends StatefulWidget { final MockTool tool; const _PShell({required this.tool}); @override State<_PShell> createState() => _PShellState(); }
class _PShellState extends State<_PShell> {
  String? _s; bool _sv = false;
  @override Widget build(BuildContext c) {
    final t = widget.tool;
    return MysticBackground(child: Scaffold(backgroundColor: Colors.transparent, body: SafeArea(child: CustomScrollView(slivers: [
      _head(t.title, t.subtitle),
      SliverPadding(padding: EdgeInsets.fromLTRB(20, 24, 20, 40), sliver: SliverList(delegate: SliverChildListDelegate([
        ...t.sections.asMap().entries.map((e) => _po(e.value)),
        if (_s != null) ...[SizedBox(height: 20), _done(_s!, t.sections.firstWhere((x) => x.title == _s).body, false), if (!_sv) MysticButton(label: 'Lưu gợi ý này', icon: Icons.bookmark_outline_rounded, onPressed: () => setState(() => _sv = true)), if (_sv) Container(margin: EdgeInsets.only(top: 12), padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10), decoration: BoxDecoration(color: Color(0x109ED8C4), borderRadius: BorderRadius.circular(14)), child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.check_circle_rounded, color: DesignColors.moodPeaceful, size: 16), SizedBox(width: 8), Text('Đã lưu', style: TextStyle(fontSize: 12, color: DesignColors.moodPeaceful, fontWeight: FontWeight.w500))]))],
        if (t.safetyNote != null) SafetyNote(text: t.safetyNote!),
      ]))),
    ]))));
  }
  Widget _po(MockSection s) {
    final sel = _s == s.title;
    return GestureDetector(onTap: () => setState(() => _s = s.title), child: AnimatedContainer(duration: Duration(milliseconds: 200), padding: EdgeInsets.all(18), margin: EdgeInsets.only(bottom: 10), decoration: BoxDecoration(color: sel ? _sBg : _gBg, borderRadius: BorderRadius.circular(20), border: Border.all(color: sel ? _sBorder : _gBorder, width: 0.5)), child: Row(children: [
      Container(width: 44, height: 44, decoration: BoxDecoration(color: sel ? DesignColors.pearlCTA.withValues(alpha: 0.12) : _cBg, borderRadius: BorderRadius.circular(14)), child: Icon(sel ? Icons.check_circle_rounded : Icons.circle_outlined, color: sel ? DesignColors.pearlCTA : DesignColors.softMuted, size: 22)),
      SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s.title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: sel ? DesignColors.warmIvory : DesignColors.mutedBeige)), SizedBox(height: 4), Text(s.body, style: TextStyle(fontSize: 13, color: DesignColors.softMuted.withValues(alpha: 0.8), height: 1.4))])),
    ])));
  }
}

// ═══ QUIZ ═══
class _QShell extends StatefulWidget { final MockTool tool; const _QShell({required this.tool}); @override State<_QShell> createState() => _QShellState(); }
class _QShellState extends State<_QShell> {
  int _st = 0; final List<int> _a = []; bool _dd = false;
  List<Map<String, dynamic>> get _qz => widget.tool.id == 'love-language-mini' ? _lq : _pq;
  void _ans(int i) => setState(() { _a.add(i); if (_st < _qz.length - 1) _st++; else _dd = true; });
  void _rs() => setState(() { _st = 0; _a.clear(); _dd = false; });
  @override Widget build(BuildContext c) {
    final t = widget.tool;
    return MysticBackground(child: Scaffold(backgroundColor: Colors.transparent, body: SafeArea(child: CustomScrollView(slivers: [
      _head(t.title, t.subtitle),
      SliverPadding(padding: EdgeInsets.fromLTRB(20, 24, 20, 40), sliver: SliverList(delegate: SliverChildListDelegate([
        if (!_dd) ...[Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(_qz.length, (i) => AnimatedContainer(duration: Duration(milliseconds: 300), width: i <= _st ? 32 : 8, height: 4, margin: EdgeInsets.symmetric(horizontal: 3), decoration: BoxDecoration(color: i <= _st ? DesignColors.lavenderMist : DesignColors.softBorder, borderRadius: BorderRadius.circular(2))))), SizedBox(height: 24), Container(width: double.infinity, padding: EdgeInsets.all(28), decoration: BoxDecoration(color: _cBg, borderRadius: BorderRadius.circular(24), border: Border.all(color: _cBorder, width: 0.5)), child: Column(children: [
          Text('Câu ${_st + 1}/${_qz.length}', style: DesignTypography.caption), SizedBox(height: 16),
          Text(_qz[_st]['question'] as String, style: DesignTypography.body.copyWith(fontSize: 17, color: DesignColors.warmIvory, height: 1.5), textAlign: TextAlign.center), SizedBox(height: 28),
          ...(_qz[_st]['options'] as List<String>).asMap().entries.map((e) => Padding(padding: EdgeInsets.only(bottom: 10), child: SizedBox(width: double.infinity, child: GhostButton(label: e.value, onPressed: () => _ans(e.key))))),
        ]))],
        if (_dd) ...[Container(width: double.infinity, padding: EdgeInsets.all(28), decoration: BoxDecoration(color: _cBg, borderRadius: BorderRadius.circular(24), border: Border.all(color: _cBorder, width: 0.5)), child: Column(children: [
          Icon(Icons.auto_awesome, color: DesignColors.lavenderMist, size: 32), SizedBox(height: 20),
          Text(t.id == 'soft-personality-test' ? 'Bạn có xu hướng quan sát trước khi phản ứng.' : 'Cách bạn nhận sự quan tâm là qua những hành động nhỏ hằng ngày.', style: DesignTypography.quote, textAlign: TextAlign.center), SizedBox(height: 24),
          ...t.sections.map((s) => Padding(padding: EdgeInsets.only(top: 12), child: Container(padding: EdgeInsets.all(16), decoration: BoxDecoration(color: _gBg, borderRadius: BorderRadius.circular(14)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(s.title, style: DesignTypography.caption.copyWith(color: DesignColors.pearlCTA)), SizedBox(height: 8), Text(s.body, style: DesignTypography.bodySmall.copyWith(height: 1.5))])))),
          SizedBox(height: 20), GhostButton(label: 'Làm lại', onPressed: _rs),
        ])), if (t.safetyNote != null) ...[SizedBox(height: 20), SafetyNote(text: t.safetyNote!)]],
      ]))),
    ]))));
  }
}

// ═══ WRITING ═══
class _WShell extends StatefulWidget { final MockTool tool; const _WShell({required this.tool}); @override State<_WShell> createState() => _WShellState(); }
class _WShellState extends State<_WShell> {
  final _ctrl = TextEditingController();
  bool _sv = false; String _af = '';
  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  List<Widget> _body(MockTool t) {
    if (_sv) {
      return [
        _done('Đã lưu cho bạn', 'Bạn có thể quay lại đọc bất cứ lúc nào.', false),
        if (_ctrl.text.isNotEmpty) _gc(hl: true, c: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Những gì bạn đã viết', style: DesignTypography.caption.copyWith(color: DesignColors.lavenderMist)),
          SizedBox(height: 12), Text(_ctrl.text, style: DesignTypography.body.copyWith(color: DesignColors.mutedBeige, fontStyle: FontStyle.italic, height: 1.6)),
        ])),
        SizedBox(height: 16), _lbl('Sau khi viết, bạn thấy thế nào?'),
        ...['Nhẹ hơn', 'Rõ ràng hơn', 'Vẫn còn nặng', 'Không rõ'].map((m) => _chip(m, _af == m, () => setState(() => _af = m))),
        if (_af.isNotEmpty) Container(
          margin: EdgeInsets.only(top: 12),
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(color: Color(0x109ED8C4), borderRadius: BorderRadius.circular(14)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.check_circle_rounded, color: DesignColors.moodPeaceful, size: 16),
            SizedBox(width: 8),
            Text('Đã ghi nhận — "$_af"', style: TextStyle(fontSize: 12, color: DesignColors.moodPeaceful, fontWeight: FontWeight.w500)),
          ]),
        ),
        if (t.safetyNote != null) ...[SizedBox(height: 16), SafetyNote(text: t.safetyNote!)],
      ];
    }
    return [
      if (t.sections.isNotEmpty) _sSec(t.sections.first),
      SizedBox(height: 8),
      Container(
        width: double.infinity, padding: EdgeInsets.all(20),
        decoration: BoxDecoration(color: _gBg, borderRadius: BorderRadius.circular(20), border: Border.all(color: _gBorder, width: 0.5)),
        child: TextField(
          controller: _ctrl, maxLines: 5,
          style: DesignTypography.body.copyWith(height: 1.7),
          cursorColor: DesignColors.lavenderMist,
          decoration: InputDecoration(hintText: 'Viết ở đây...', hintStyle: TextStyle(color: DesignColors.softMuted.withValues(alpha: 0.5)), border: InputBorder.none, contentPadding: EdgeInsets.zero),
        ),
      ),
      SizedBox(height: 14),
      MysticButton(label: 'Lưu lại', icon: Icons.check_rounded, onPressed: () => setState(() => _sv = true)),
      if (t.safetyNote != null) ...[SizedBox(height: 16), SafetyNote(text: t.safetyNote!)],
    ];
  }

  @override Widget build(BuildContext c) {
    final t = widget.tool;
    return MysticBackground(child: Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(children: [
        SizedBox(height: 56),
        Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(t.title, style: DesignTypography.heading.copyWith(fontSize: 27)),
          SizedBox(height: 10),
          Text(t.subtitle, style: TextStyle(fontSize: 14, color: DesignColors.softMuted, height: 1.5)),
        ])),
        Expanded(child: ListView(
          padding: EdgeInsets.fromLTRB(20, 24, 20, 40),
          children: _body(t),
        )),
      ]),
    ));
  }
}

// ═══ SPIN ═══
class _SpinShell extends StatefulWidget { final MockTool tool; const _SpinShell({required this.tool}); @override State<_SpinShell> createState() => _SpinShellState(); }
class _SpinShellState extends State<_SpinShell> with SingleTickerProviderStateMixin {
  bool _sp = false; String _r = ''; late final AnimationController _ac; late final Animation<double> _an;
  @override void initState() { super.initState(); _ac = AnimationController(duration: Duration(milliseconds: 1200), vsync: this); _an = Tween(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _ac, curve: Curves.easeOutBack)); }
  @override void dispose() { _ac.dispose(); super.dispose(); }
  final _pm = { 'Cho ăn': 'Thú cưng của bạn đã no. Nó muốn bạn cũng tự thưởng cho mình điều gì đó tốt lành hôm nay.', 'Vuốt ve': 'Thú cưng đang rên gừ gừ. Đôi khi chỉ cần một cái chạm nhẹ.', 'Chơi cùng': 'Thú cưng đang chạy vòng vòng vui vẻ!', 'Cho ngủ': 'Thú cưng đã cuộn tròn ngủ ngon. Bạn cũng xứng đáng nghỉ ngơi.' };
  void _spn() { if (_sp) return; _ac.forward(); Future.delayed(Duration(milliseconds: 800), () { final o = ['Một tia nắng sáng nay','Hơi thở đều đặn của bạn','Người giữ cửa cho bạn','Bài hát cũ bất chợt','Một tin nhắn bất ngờ','Ly nước mát','Đôi giày đưa bạn đi','Người bạn thầm lặng']; setState(() { _sp = true; _r = o[DateTime.now().millisecond % o.length]; }); }); }
  void _pet(String a) => setState(() { _sp = true; _r = _pm[a] ?? ''; });
  IconData _pi(String a) { switch(a) { case 'Cho ăn': return Icons.restaurant_rounded; case 'Vuốt ve': return Icons.pets_rounded; case 'Chơi cùng': return Icons.sports_esports_rounded; default: return Icons.bedtime_rounded; } }
  Widget _spinBody(bool ip, MockTool t) {
    if (ip) {
      final chips = t.actionChips ?? [];
      return Column(children: [
        _lbl('Chọn hành động'),
        ...chips.map((x) => GestureDetector(
          onTap: () => _pet(x),
          child: Container(
            padding: EdgeInsets.all(16), margin: EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(color: _gBg, borderRadius: BorderRadius.circular(16), border: Border.all(color: _gBorder, width: 0.5)),
            child: Row(children: [
              Container(width: 36, height: 36, decoration: BoxDecoration(color: _cBg, borderRadius: BorderRadius.circular(12)), child: Icon(_pi(x), color: DesignColors.lavenderMist, size: 18)),
              SizedBox(width: 12),
              Expanded(child: Text(x, style: TextStyle(fontSize: 15, color: DesignColors.mutedBeige))),
            ]),
          ),
        )),
      ]);
    }
    return Center(child: GestureDetector(
      onTap: _spn,
      child: AnimatedBuilder(
        animation: _an,
        builder: (_, ch) => Transform.rotate(
          angle: _an.value * 4 * 3.14159,
          child: Container(
            width: 120, height: 120,
            decoration: BoxDecoration(shape: BoxShape.circle, color: _cBg, border: Border.all(color: _cBorder, width: 1)),
            child: Icon(Icons.casino, color: DesignColors.lavenderMist, size: 48),
          ),
        ),
      ),
    ));
  }
  @override Widget build(BuildContext c) {
    final t = widget.tool; final ip = t.id == 'digital-pet';
    return MysticBackground(child: Scaffold(backgroundColor: Colors.transparent, body: SafeArea(child: CustomScrollView(slivers: [
      _head(t.title, t.subtitle),
      SliverPadding(padding: EdgeInsets.fromLTRB(20, 24, 20, 40), sliver: SliverList(delegate: SliverChildListDelegate([
        ...t.sections.map((s) => _sSec(s)), SizedBox(height: 20),
        if (!_sp) _spinBody(ip, t),
        if (_sp) _done(ip ? 'Đã chăm thú cưng' : 'Điều để biết ơn', _r, false),
        if (t.safetyNote != null) SafetyNote(text: t.safetyNote!),
      ]))),
    ]))));
  }
}

// ═══ REVEAL ═══
class _RevShell extends StatefulWidget { final MockTool tool; const _RevShell({required this.tool}); @override State<_RevShell> createState() => _RevShellState(); }
class _RevShellState extends State<_RevShell> with SingleTickerProviderStateMixin {
  bool _rv = false; late final AnimationController _ac;
  @override void initState() { super.initState(); _ac = AnimationController(duration: Duration(milliseconds: 600), vsync: this); }
  @override void dispose() { _ac.dispose(); super.dispose(); }
  void _r() { if (_rv) return; _ac.forward(); Future.delayed(Duration(milliseconds: 400), () => setState(() => _rv = true)); }
  @override Widget build(BuildContext c) {
    final t = widget.tool; final l = t.actionChips?.firstOrNull ?? 'Mở ra';
    return MysticBackground(child: Scaffold(backgroundColor: Colors.transparent, body: SafeArea(child: CustomScrollView(slivers: [
      _head(t.title, t.subtitle),
      SliverPadding(padding: EdgeInsets.fromLTRB(20, 24, 20, 40), sliver: SliverList(delegate: SliverChildListDelegate([
        ...t.sections.map((s) => _sSec(s)), SizedBox(height: 20),
        if (!_rv) _revealBtn(l),
        if (_rv) _done(t.completionTitle ?? 'Đã mở', t.completionBody ?? '', false),
        if (t.safetyNote != null) SafetyNote(text: t.safetyNote!),
      ]))),
    ]))));
  }
  Widget _revealBtn(String label) {
    return GestureDetector(
      onTap: _r,
      child: AnimatedBuilder(
        animation: _ac,
        builder: (_, ch) => Transform.scale(
          scale: 1.0 - (_ac.value * 0.04),
          child: Container(
            width: double.infinity, padding: EdgeInsets.all(32),
            decoration: BoxDecoration(color: _cBg, borderRadius: BorderRadius.circular(24), border: Border.all(color: _cBorder, width: 0.5)),
            child: Column(children: [
              AnimatedSwitcher(duration: Duration(milliseconds: 400), child: Icon(_rv ? Icons.auto_awesome : Icons.touch_app_rounded, key: ValueKey(_rv), color: DesignColors.lavenderMist, size: 40)),
              SizedBox(height: 16),
              Text(label, style: DesignTypography.body.copyWith(fontSize: 16, color: DesignColors.warmIvory, fontWeight: FontWeight.w600), textAlign: TextAlign.center),
              SizedBox(height: 8),
              Text('Chạm để mở', style: TextStyle(fontSize: 13, color: DesignColors.softMuted)),
            ]),
          ),
        ),
      ),
    );
  }
}

const _pq = [
  {'question':'Khi thấy tình huống mới, bạn thường làm gì?','options':['Quan sát trước','Tham gia ngay','Hỏi ý kiến bạn']},
  {'question':'Sau ngày dài, bạn cần điều gì nhất?','options':['Không gian yên tĩnh','Trò chuyện với người thân','Làm điều sáng tạo']},
  {'question':'Khi phải quyết định, bạn dựa vào đâu?','options':['Cảm giác bên trong','Phân tích lý trí','Lời khuyên của người khác']},
];
const _lq = [
  {'question':'Điều gì khiến bạn thấy được quan tâm nhất?','options':['Tin nhắn hỏi han nhỏ','Thời gian bên cạnh','Món quà bất ngờ']},
  {'question':'Khi ai đó làm bạn tổn thương, thường là vì?','options':['Không để ý cảm xúc','Hứa nhưng không làm','Không dành thời gian']},
  {'question':'Cách bạn thể hiện quan tâm?','options':['Lắng nghe thật kỹ','Làm việc nhỏ giúp họ','Nói lời nhẹ nhàng']},
];

/// Data model for mock tool shells.
/// A MockTool defines a feature card, its content, and interactive behaviour.
class MockTool {
  final String id;
  final String route;
  final String title;
  final String subtitle;
  final String iconKey;
  final String category;
  final List<MockSection> sections;
  final String? safetyNote;
  final String? ctaLabel;
  final String? ctaRoute;
  final MockToolVariant variant;

  /// Interactive action chips — user taps to select one, triggering completion.
  final List<String>? actionChips;

  /// Shown after user interacts (completion state).
  final String? completionTitle;
  final String? completionBody;

  /// For standard care tools — a checklist of steps user can tick off.
  final List<String>? checklist;

  /// Whether sections are expandable (for Insight tools).
  final bool expandable;

  const MockTool({
    required this.id,
    required this.route,
    required this.title,
    required this.subtitle,
    required this.iconKey,
    required this.category,
    required this.sections,
    this.safetyNote,
    this.ctaLabel,
    this.ctaRoute,
    this.variant = MockToolVariant.standard,
    this.actionChips,
    this.completionTitle,
    this.completionBody,
    this.checklist,
    this.expandable = false,
  });
}

class MockSection {
  final String title;
  final String body;
  final String? highlight;

  const MockSection({
    required this.title,
    required this.body,
    this.highlight,
  });
}

enum MockToolVariant {
  standard,
  quiz,
  writing,
  picker,
  spin,
  reveal,
}

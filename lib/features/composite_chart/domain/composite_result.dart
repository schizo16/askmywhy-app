/// Local reflective placehoalder result for composite chart.
/// Used when backend API is unavailable or user is guest.
class CompositeChartResult {
  final String overview;
  final String energy;
  final List<String> strengths;
  final List<String> watchOut;
  final String reflectionSuggestion;
  final String reflectionQuestion;
  final String safetyNote;
  final bool isBackendGenerated;
  final bool isLocalPlaceholder;
  final bool missingHour;
  final bool missingPlace;

  const CompositeChartResult({
    required this.overview,
    required this.energy,
    this.strengths = const [],
    this.watchOut = const [],
    this.reflectionSuggestion = '',
    this.reflectionQuestion = '',
    this.safetyNote = 'Nội dung này chỉ mang tính tham khảo và phản tư, không phải kết luận chắc chắn về tương lai hay số mệnh.',
    this.isBackendGenerated = false,
    this.isLocalPlaceholder = false,
    this.missingHour = false,
    this.missingPlace = false,
  });
}

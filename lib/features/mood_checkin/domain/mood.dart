/// Stable internal enum for mood types.
/// UI displays Vietnamese labels; backend stores English keys.
enum MoodType {
  happy,
  peaceful,
  neutral,
  tired,
  anxious,
  stressed,
  sad,
  angry,
  empty,
  unmotivated;

  String get uiLabel {
    switch (this) {
      case MoodType.happy: return 'Vui';
      case MoodType.peaceful: return 'Bình yên';
      case MoodType.neutral: return 'Bình thường';
      case MoodType.tired: return 'Mệt';
      case MoodType.anxious: return 'Lo lắng';
      case MoodType.stressed: return 'Stress';
      case MoodType.sad: return 'Buồn';
      case MoodType.angry: return 'Cáu';
      case MoodType.empty: return 'Trống rỗng';
      case MoodType.unmotivated: return 'Thiếu động lực';
    }
  }

  String get apiValue => name;

  static MoodType fromApi(String value) {
    return MoodType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => MoodType.neutral,
    );
  }
}

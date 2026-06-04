/// Stable internal enum for reason tags (factors affecting mood).
enum ReasonTag {
  workStudy,
  relationship,
  family,
  friends,
  money,
  health,
  sleep,
  socialMedia,
  future,
  unknown;

  String get uiLabel {
    switch (this) {
      case ReasonTag.workStudy: return 'Học tập / công việc';
      case ReasonTag.relationship: return 'Tình cảm';
      case ReasonTag.family: return 'Gia đình';
      case ReasonTag.friends: return 'Bạn bè';
      case ReasonTag.money: return 'Tiền bạc';
      case ReasonTag.health: return 'Sức khỏe';
      case ReasonTag.sleep: return 'Giấc ngủ';
      case ReasonTag.socialMedia: return 'Mạng xã hội';
      case ReasonTag.future: return 'Tương lai';
      case ReasonTag.unknown: return 'Không rõ';
    }
  }

  String get apiValue => name;

  static ReasonTag fromApi(String value) {
    return ReasonTag.values.firstWhere(
      (e) => e.name == value,
      orElse: () => ReasonTag.unknown,
    );
  }
}

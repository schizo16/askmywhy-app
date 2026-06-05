/// Birth profile for composite chart generation.
class BirthProfile {
  final String? name;
  final String birthDate; // YYYY-MM-DD
  final int? birthHour; // 0-23
  final int? birthMinute; // 0-59
  final String? gender; // "nam", "nữ", null
  final String? birthPlace;
  final String? phoneNumber;

  const BirthProfile({
    this.name,
    required this.birthDate,
    this.birthHour,
    this.birthMinute,
    this.gender,
    this.birthPlace,
    this.phoneNumber,
  });

  bool get hasHour => birthHour != null;
  bool get hasGender => gender != null && gender!.isNotEmpty;
  bool get isComplete => hasHour && hasGender;

  Map<String, dynamic> toJson() => {
    if (name != null) 'name': name,
    'birth_date': birthDate,
    if (birthHour != null) 'birth_hour': birthHour,
    if (birthMinute != null) 'birth_minute': birthMinute,
    if (gender != null) 'gender': gender,
    if (birthPlace != null) 'birth_place': birthPlace,
    if (phoneNumber != null) 'phone_number': phoneNumber,
  };

  factory BirthProfile.fromJson(Map<String, dynamic> j) => BirthProfile(
    name: j['name'],
    birthDate: j['birth_date'] ?? '',
    birthHour: j['birth_hour'],
    birthMinute: j['birth_minute'],
    gender: j['gender'],
    birthPlace: j['birth_place'],
    phoneNumber: j['phone_number'],
  );
}

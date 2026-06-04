import 'package:flutter/material.dart';
import '../../mood_checkin/domain/mood.dart';

/// Tracks the user's onboarding choices.
/// All fields are optional — user can skip any step.
class OnboardingState {
  final List<String> goals;
  final MoodType? recentMood;
  final String? nickname;
  final String? birthDate; // YYYY-MM-DD
  final String? birthTime; // HH:MM
  final String? birthPlace;
  final String? gender; // nam/nu
  final List<String> preferredSupport;

  const OnboardingState({
    this.goals = const [],
    this.recentMood,
    this.nickname,
    this.birthDate,
    this.birthTime,
    this.birthPlace,
    this.gender,
    this.preferredSupport = const [],
  });

  OnboardingState copyWith({
    List<String>? goals,
    MoodType? recentMood,
    String? nickname,
    String? birthDate,
    String? birthTime,
    String? birthPlace,
    String? gender,
    List<String>? preferredSupport,
  }) {
    return OnboardingState(
      goals: goals ?? this.goals,
      recentMood: recentMood ?? this.recentMood,
      nickname: nickname ?? this.nickname,
      birthDate: birthDate ?? this.birthDate,
      birthTime: birthTime ?? this.birthTime,
      birthPlace: birthPlace ?? this.birthPlace,
      gender: gender ?? this.gender,
      preferredSupport: preferredSupport ?? this.preferredSupport,
    );
  }

  bool get isComplete => true;

  Map<String, dynamic> toJson() => {
    'goals': goals,
    'recent_mood': recentMood?.name,
    'nickname': nickname,
    'birth_date': birthDate,
    'birth_time': birthTime,
    'birth_place': birthPlace,
    'gender': gender,
    'preferred_support': preferredSupport,
  };

  factory OnboardingState.fromJson(Map<String, dynamic> json) {
    return OnboardingState(
      goals: (json['goals'] as List?)?.cast<String>() ?? [],
      recentMood: json['recent_mood'] != null
          ? MoodType.values.firstWhere(
              (m) => m.name == json['recent_mood'],
              orElse: () => MoodType.neutral,
            )
          : null,
      nickname: json['nickname'],
      birthDate: json['birth_date'],
      birthTime: json['birth_time'],
      birthPlace: json['birth_place'],
      gender: json['gender'],
      preferredSupport:
          (json['preferred_support'] as List?)?.cast<String>() ?? [],
    );
  }
}

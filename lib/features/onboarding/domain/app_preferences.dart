import 'package:equatable/equatable.dart';

class AppPreferences extends Equatable {
  const AppPreferences({
    this.learningLanguage,
    this.explanationLanguage = 'en',
    this.onboardingDone = false,
  });

  final String? learningLanguage;
  final String explanationLanguage;
  final bool onboardingDone;

  AppPreferences copyWith({
    String? learningLanguage,
    String? explanationLanguage,
    bool? onboardingDone,
  }) =>
      AppPreferences(
        learningLanguage: learningLanguage ?? this.learningLanguage,
        explanationLanguage: explanationLanguage ?? this.explanationLanguage,
        onboardingDone: onboardingDone ?? this.onboardingDone,
      );

  @override
  List<Object?> get props => [learningLanguage, explanationLanguage, onboardingDone];
}

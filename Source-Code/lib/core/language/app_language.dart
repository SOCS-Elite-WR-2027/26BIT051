enum AppLanguage { en, ta }

extension AppLanguageX on AppLanguage {
  String get code => switch (this) {
        AppLanguage.en => 'en',
        AppLanguage.ta => 'ta',
      };

  String get label => switch (this) {
        AppLanguage.en => 'English',
        AppLanguage.ta => 'தமிழ்',
      };
}

// ignore_for_file: public_member_api_docs, sort_constructors_first
class AppSettings {
  final bool? darkMode;
  final String? language;

  AppSettings({this.darkMode, this.language});

  AppSettings copyWith({bool? darkMode, String? language}) {
    return AppSettings(
      darkMode: darkMode ?? this.darkMode,
      language: language ?? this.language,
    );
  }
}

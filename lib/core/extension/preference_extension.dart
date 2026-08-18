enum PreferenceEnum {
  SUBSCRIPTION,LEVEL,LEVEL_SCORE,BEST_SCORE,VIBRATION,SOUNDS,MUSIC,SOURCE_LANGUAGE,TARGET_LANGUAGE
}

extension value on PreferenceEnum? {

  String get rawValue {
    switch (this) {
      case PreferenceEnum.SUBSCRIPTION:
        return "subscription";
      case PreferenceEnum.LEVEL:
        return "level";
      case PreferenceEnum.LEVEL_SCORE:
        return "level_score";
      case PreferenceEnum.BEST_SCORE:
        return "best_score";
      case PreferenceEnum.VIBRATION:
        return "vibration";
      case PreferenceEnum.SOUNDS:
        return "sounds";
      case PreferenceEnum.MUSIC:
        return "music";
      case PreferenceEnum.SOURCE_LANGUAGE:
        return "source_language";
      case PreferenceEnum.TARGET_LANGUAGE:
        return "target_language";
      default:
        throw 'error';
    }
  }
}

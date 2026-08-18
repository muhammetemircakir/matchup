enum TableName {
  WORDS,
}

extension TableNameExtension on TableName? {

  String get rawValue {
    switch (this) {
      case TableName.WORDS:
        return 'words';

      default:
        throw 'error';
    }
  }
}

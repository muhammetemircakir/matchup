class  Words {
  int? wordsId;
  int? level;
  String? en;
  String? tr;
  String? de;
  String? es;
  String? fr;
  String? it;
  String? pt;
  String? sv;
  String? hi;
  String? ur;
  String? ar;
  String? ru;
  String? zh;
  String? ja;
  String? ko;
  String? id;
  String? pl;
  String? cs;
  String? ro;


  Words({this.wordsId,this.level, this.en, this.tr,this.de,this.es,this.fr,this.it,this.pt,this.sv,this.hi,this.ur,this.ar,this.ru,this.zh,this.ja,this.ko,
  this.id,this.pl,this.cs,this.ro});

  Map<String, dynamic> toMap() {
    return {
      'wordsId':  wordsId,
      'level': level,
      'en':  en,
      'tr': tr,
      'de':  de,
      'es':  es,
      'fr':  fr,
      'it':  it,
      'pt':  pt,
      'sv':  sv,
      'hi':  hi,
      'ur':  ur,
      'ar':  ar,
      'ru':  ru,
      'zh':  zh,
      'ja':  ja,
      'ko':  ko,
      'id':  id,
      'pl':  pl,
      'cs':  cs,
      'ro':  ro,
    };
  }

  static Words fromMap(Map<dynamic, dynamic> map) {
    return Words(
      wordsId: map['wordsId'],
      level: map['level'],
      en: map['en'],
      tr: map['tr'],
      de: map['de'],
      es: map['es'],
      fr: map['fr'],
      it: map['it'],
      pt: map['pt'],
      sv: map['sv'],
      hi: map['hi'],
      ur: map['ur'],
      ar: map['ar'],
      ru: map['ru'],
      zh: map['zh'],
      ja: map['ja'],
      ko: map['ko'],
      id: map['id'],
      pl: map['pl'],
      cs: map['cs'],
      ro: map['ro'],
    );
  }
}

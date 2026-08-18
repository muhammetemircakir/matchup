
import 'package:get/get_rx/src/rx_types/rx_types.dart';

class Weekly {
  int week;
  RxList<DateTime> days;

  Weekly({required this.week, required this.days});

  Map<String, dynamic> toMap() {
    return {
      'week': week,
      'days': days.map((day) => day.toString()).toList(),
    };
  }

  static Weekly fromMap(Map<String, dynamic> map) {
    return Weekly(
      week: map['week'],
      days: RxList<DateTime>.from(map['days'].map((day) => DateTime.parse(day))),
    );
  }
}


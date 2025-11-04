import 'package:equatable/equatable.dart';

class CandleOHLC extends Equatable {
  final num? time;
  final num? open;
  final num? high;
  final num? low;
  final num? close;

  const CandleOHLC({this.time, this.open, this.high, this.low, this.close});

  factory CandleOHLC.fromJson(Map<String, dynamic> json) {
    return CandleOHLC(
      time: json['time'],
      open: json['open'],
      high: json['high'],
      low: json['low'],
      close: json['close'],
    );
  }

  Map<String, dynamic> toJson() => {
    "time": time,
    "open": open,
    "high": high,
    "low": low,
    "close": close,
  };

  @override
  List<Object?> get props => [time, open, high, close];
}

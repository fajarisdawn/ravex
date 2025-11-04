import 'package:equatable/equatable.dart';

class SymbolRoi extends Equatable {
  const SymbolRoi({
    required this.times,
    required this.currency,
    required this.percentage,
  });

  final double times;
  final String currency;
  final double percentage;

  factory SymbolRoi.fromJson(Map<String, dynamic> json) {
    return SymbolRoi(
      times: json["times"] ?? 0.0,
      currency: json["currency"] ?? "",
      percentage: json["percentage"] ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
    "times": times,
    "currency": currency,
    "percentage": percentage,
  };

  @override
  List<Object?> get props => [times, currency, percentage];
}

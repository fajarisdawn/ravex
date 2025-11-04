import 'package:equatable/equatable.dart';

class CoinPlatform extends Equatable {
  const CoinPlatform({required this.ethereum, required this.polygonPos});

  final String ethereum;
  final String polygonPos;

  factory CoinPlatform.fromJson(Map<String, dynamic> json) {
    return CoinPlatform(
      ethereum: json["ethereum"] ?? "",
      polygonPos: json["polygon-pos"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
    "ethereum": ethereum,
    "polygon-pos": polygonPos,
  };

  @override
  List<Object?> get props => [ethereum, polygonPos];
}

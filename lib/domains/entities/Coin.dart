import 'package:equatable/equatable.dart';
import 'package:ravexchangeapp/domains/entities/CoinPlatform.dart';

class Coin extends Equatable {
  const Coin({
    required this.id,
    required this.symbol,
    required this.name,
    required this.platforms,
  });

  final String id;
  final String symbol;
  final String name;
  final CoinPlatform? platforms;

  factory Coin.fromJson(Map<String, dynamic> json) {
    return Coin(
      id: json["id"] ?? "",
      symbol: json["symbol"] ?? "",
      name: json["name"] ?? "",
      platforms: json["platforms"] == null
          ? null
          : CoinPlatform.fromJson(json["platforms"]),
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "symbol": symbol,
    "name": name,
    "platforms": platforms?.toJson(),
  };

  @override
  List<Object?> get props => [id, symbol, name, platforms];
}

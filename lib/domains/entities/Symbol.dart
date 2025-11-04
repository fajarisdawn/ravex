import 'package:equatable/equatable.dart';

class Symbol extends Equatable {
  const Symbol({
    this.id,
    this.symbol,
    this.name,
    this.image,
    this.currentPrice,
    this.marketCap,
    this.marketCapRank,
    this.fullyDilutedValuation,
    this.totalVolume,
    this.high24H,
    this.low24H,
    this.priceChange24H,
    this.priceChangePercentage24H,
    this.marketCapChange24H,
    this.marketCapChangePercentage24H,
    this.circulatingSupply,
    this.totalSupply,
    this.maxSupply,
    this.ath,
    this.athChangePercentage,
    this.athDate,
    this.atl,
    this.atlChangePercentage,
    this.atlDate,
    this.roi,
    this.lastUpdated,
  });

  final String? id;
  final String? symbol;
  final String? name;
  final String? image;
  final num? currentPrice;
  final num? marketCap;
  final num? marketCapRank;
  final num? fullyDilutedValuation;
  final num? totalVolume;
  final num? high24H;
  final num? low24H;
  final num? priceChange24H;
  final num? priceChangePercentage24H;
  final num? marketCapChange24H;
  final num? marketCapChangePercentage24H;
  final num? circulatingSupply;
  final num? totalSupply;
  final num? maxSupply;
  final num? ath;
  final num? athChangePercentage;
  final String? athDate;
  final num? atl;
  final num? atlChangePercentage;
  final String? atlDate;
  final Roi? roi;
  final String? lastUpdated;

  factory Symbol.fromJson(Map<String, dynamic> json) {
    return Symbol(
      id: json["id"] ?? "",
      symbol: json["symbol"] ?? "",
      name: json["name"] ?? "",
      image: json["image"] ?? "",
      currentPrice: json["current_price"] ?? 0.0,
      marketCap: json["market_cap"] ?? 0,
      marketCapRank: json["market_cap_rank"] ?? 0,
      fullyDilutedValuation: json["fully_diluted_valuation"] ?? 0,
      totalVolume: json["total_volume"] ?? 0.0,
      high24H: json["high_24h"] ?? 0.0,
      low24H: json["low_24h"] ?? 0.0,
      priceChange24H: json["price_change_24h"] ?? 0.0,
      priceChangePercentage24H: json["price_change_percentage_24h"] ?? 0.0,
      marketCapChange24H: json["market_cap_change_24h"] ?? 0.0,
      marketCapChangePercentage24H:
          json["market_cap_change_percentage_24h"] ?? 0.0,
      circulatingSupply: json["circulating_supply"] ?? 0.0,
      totalSupply: json["total_supply"] ?? 0.0,
      maxSupply: json["max_supply"] ?? 0.0,
      ath: json["ath"] ?? 0.0,
      athChangePercentage: json["ath_change_percentage"] ?? 0.0,
      athDate: json["ath_date"] ?? "",
      atl: json["atl"] ?? 0.0,
      atlChangePercentage: json["atl_change_percentage"] ?? 0.0,
      atlDate: json["atl_date"] ?? "",
      roi: json["roi"] == null ? null : Roi.fromJson(json["roi"]),
      lastUpdated: json["last_updated"] ?? "",
    );
  }

  Map<String, dynamic> toJson() => {
    "id": id,
    "symbol": symbol,
    "name": name,
    "image": image,
    "current_price": currentPrice,
    "market_cap": marketCap,
    "market_cap_rank": marketCapRank,
    "fully_diluted_valuation": fullyDilutedValuation,
    "total_volume": totalVolume,
    "high_24h": high24H,
    "low_24h": low24H,
    "price_change_24h": priceChange24H,
    "price_change_percentage_24h": priceChangePercentage24H,
    "market_cap_change_24h": marketCapChange24H,
    "market_cap_change_percentage_24h": marketCapChangePercentage24H,
    "circulating_supply": circulatingSupply,
    "total_supply": totalSupply,
    "max_supply": maxSupply,
    "ath": ath,
    "ath_change_percentage": athChangePercentage,
    "ath_date": athDate,
    "atl": atl,
    "atl_change_percentage": atlChangePercentage,
    "atl_date": atlDate,
    "roi": roi?.toJson(),
    "last_updated": lastUpdated,
  };

  @override
  List<Object?> get props => [
    id,
    symbol,
    name,
    image,
    currentPrice,
    marketCap,
    marketCapRank,
    fullyDilutedValuation,
    totalVolume,
    high24H,
    low24H,
    priceChange24H,
    priceChangePercentage24H,
    marketCapChange24H,
    marketCapChangePercentage24H,
    circulatingSupply,
    totalSupply,
    maxSupply,
    ath,
    athChangePercentage,
    athDate,
    atl,
    atlChangePercentage,
    atlDate,
    roi,
    lastUpdated,
  ];
}

class Roi extends Equatable {
  const Roi({
    required this.times,
    required this.currency,
    required this.percentage,
  });

  final double times;
  final String currency;
  final double percentage;

  factory Roi.fromJson(Map<String, dynamic> json) {
    return Roi(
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

import 'dart:core';
import 'package:dio/dio.dart';
import 'package:ravexchangeapp/domains/entities/CandleOHLC.dart';
import 'package:ravexchangeapp/services/networks/Network.dart';
import 'package:ravexchangeapp/services/networks/NetworkPath.dart';
import 'package:ravexchangeapp/utils/constants/StorageName.dart';
import 'package:ravexchangeapp/utils/storage/Storage.dart';

abstract class TradeRepository {
  Future<List<CandleOHLC>> getOHLCCandles();
}

class TradeRepositoryImplementation implements TradeRepository {
  final network = Dio();

  @override
  Future<List<CandleOHLC>> getOHLCCandles() async {
    network.interceptors.add(Network());
    String id = await Storage.getString(LOCALSTORAGENAME.savedSymbol.name);
    String tf = await Storage.getString(LOCALSTORAGENAME.savedTimeframe.name);
    String cr = await Storage.getString(LOCALSTORAGENAME.savedCurrency.name);

    final Response<dynamic> resp = await network.get(
      ("${NetworkPath.coins.rawValue}/$id/ohlc?vs_currency=$cr&days=$tf&precission=full"),
    );

    var candleList = [];
    List<CandleOHLC> wickList = [];
    List<dynamic> values = [];
    values = resp.data;

    if (values.isNotEmpty) {
      for (int i = 0; i < values.length; i++) {
        if (values[i] != null) {
          var map = values[i];
          candleList.add(map);
          List<String> name = ["time", "open", "high", "low", "close"];
          final json = Map<String, dynamic>.fromIterables(name, map);
          wickList.add(CandleOHLC.fromJson(json));
        }
      }
    } else {
      throw Exception('Failed to load data');
    }

    return wickList;
  }
}

import 'dart:core';
import 'package:dio/dio.dart';
import 'package:ravexchangeapp/domains/entities/Coin.dart';
import 'package:ravexchangeapp/domains/entities/Symbol.dart';
import 'package:ravexchangeapp/services/networks/Network.dart';
import 'package:ravexchangeapp/services/networks/NetworkPath.dart';
import 'package:ravexchangeapp/utils/constants/StorageName.dart';
import 'package:ravexchangeapp/utils/storage/Storage.dart';

abstract class SymbolRepository {
  Future<List<Symbol>> getSymbols();
  Future<List<Coin>> getCoinList();
}

class SymbolRepositoryImplementation implements SymbolRepository {
  final network = Dio();

  @override
  Future<List<Symbol>> getSymbols() async {
    network.interceptors.add(Network());
    String cr = await Storage.getString(LOCALSTORAGENAME.savedCurrency.name);
    final Response<dynamic> resp = await network.get(
      ("${NetworkPath.coins.rawValue}/markets?vs_currency=$cr"),
    );

    final consta = resp.data as Iterable;
    final objects = consta.map((e) {
      final object = Symbol.fromJson(e);
      return object;
    }).toList();

    return objects;
  }

  @override
  Future<List<Coin>> getCoinList() async {
    network.interceptors.add(Network());
    String cr = await Storage.getString(LOCALSTORAGENAME.savedCurrency.name);
    final Response<dynamic> resp = await network.get(
      ("${NetworkPath.coins.rawValue}/markets?vs_currency=$cr"),
    );

    final consta = resp.data as Iterable;
    final objects = consta.map((e) {
      final object = Coin.fromJson(e);
      return object;
    }).toList();

    return objects;
  }
}

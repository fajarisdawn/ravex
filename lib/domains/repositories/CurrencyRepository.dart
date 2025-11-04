// ignore_for_file: file_names

import 'dart:core';

import 'package:dio/dio.dart';
import 'package:ravexchangeapp/services/networks/Network.dart';
import 'package:ravexchangeapp/services/networks/NetworkPath.dart';

abstract class CurrencyRepository {
  Future<List<String>> getCurrencies();
}

class CurrencyRepositoryImplementation implements CurrencyRepository {
  final network = Dio();

  @override
  Future<List<String>> getCurrencies() async {
    network.interceptors.add(Network());
    final Response<dynamic> resp = await network.get(
      (NetworkPath.currencies.rawValue),
    );

    // ensure the response data is a list of strings
    final List<String> response = resp.data is List
        ? List<String>.from(resp.data)
        : <String>[];
    return response;
  }
}

import 'package:ravexchangeapp/domains/entities/CandleOHLC.dart';
import 'package:ravexchangeapp/domains/entities/Coin.dart';
import 'package:ravexchangeapp/domains/repositories/SymbolRepository.dart';
import 'package:ravexchangeapp/domains/repositories/TradeRepository.dart';

class TradeUseCase {
  final TradeRepository repository;
  final SymbolRepository? symbolRepository;

  TradeUseCase(this.repository, this.symbolRepository);

  Future<List<CandleOHLC>> call() async {
    return await repository.getOHLCCandles();
  }

  Future<List<Coin>?> getCoins() async {
    return await symbolRepository?.getCoinList();
  }
}

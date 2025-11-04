// ignore_for_file: hash_and_equals

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ravexchangeapp/domains/entities/Coin.dart' as coinentity;
import 'package:ravexchangeapp/domains/usecases/SymbolUsecase.dart';
import 'package:ravexchangeapp/domains/usecases/TradeUseCase.dart';
import 'package:ravexchangeapp/domains/entities/CandleOHLC.dart' as entity;

abstract class TradeEvent {}

class FetchTradeEvent extends TradeEvent {}

abstract class TradeState {}

class TradeInitial extends TradeState {}

class TradeLoading extends TradeState {}

class TradeLoaded extends TradeState {
  final List<entity.CandleOHLC> objects;
  final List<coinentity.Coin> coins;
  TradeLoaded(this.objects, this.coins);
}

class TradeError extends TradeState {
  final String message;
  TradeError(this.message);
}

class TradeBloc extends Bloc<TradeEvent, TradeState> {
  late final TradeUseCase _tradeUseCase;
  late final SymbolsUseCase _symbolsUseCase;

  late final Symbol? object;

  @override
  TradeBloc(this._tradeUseCase, this._symbolsUseCase) : super(TradeInitial()) {
    on<FetchTradeEvent>((currency, emit) async {
      emit(TradeLoading());
      try {
        final objects = await _tradeUseCase(); // or pass the desired symbol
        final coins = await _symbolsUseCase.repository.getCoinList();
        emit(TradeLoaded(objects, coins));
      } catch (e) {
        emit(TradeError('Failed Fetch Symbol'));
      }
    });
  }
}

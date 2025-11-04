import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ravexchangeapp/domains/usecases/SymbolUsecase.dart';
import 'package:ravexchangeapp/domains/entities/Symbol.dart' as entity;

abstract class SymbolEvent {}

class FetchSymbolEvent extends SymbolEvent {}

abstract class SymbolState {}

class SymbolInitial extends SymbolState {}

class SymbolLoading extends SymbolState {}

class SymbolLoaded extends SymbolState {
  final List<entity.Symbol> objects;
  SymbolLoaded(this.objects);
}

class SymbolError extends SymbolState {
  final String message;
  SymbolError(this.message);
}

class SymbolBloc extends Bloc<SymbolEvent, SymbolState> {
  late final SymbolsUseCase _symbolUseCase;
  @override
  SymbolBloc(this._symbolUseCase) : super(SymbolInitial()) {
    on<FetchSymbolEvent>((currency, emit) async {
      emit(SymbolLoading());
      try {
        final objects = await _symbolUseCase.repository.getSymbols();
        emit(SymbolLoaded(objects));
      } catch (e) {
        emit(SymbolError('Failed Fetch Symbol'));
      }
    });
  }
}

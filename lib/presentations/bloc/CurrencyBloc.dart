import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:localstorage/localstorage.dart';
import 'package:ravexchangeapp/domains/usecases/CurrencyUsecase.dart';

abstract class StringEvent {}

class FetchCurrencyEvent extends StringEvent {}

abstract class StringState {}

class ObjectInitial extends StringState {}

class ObjectLoading extends StringState {}

class ObjectLoaded extends StringState {
  final List<String> objects;
  final String object;
  ObjectLoaded(this.objects, this.object);
}

class ObjectError extends StringState {
  final String message;
  ObjectError(this.message);
}

class CurrencyBloc extends Bloc<StringEvent, StringState> {
  late final GetCurrenciesUseCase getCurrenciesUseCase;
  @override
  CurrencyBloc(this.getCurrenciesUseCase) : super(ObjectInitial()) {
    on<FetchCurrencyEvent>((currency, emit) async {
      emit(ObjectLoading());
      try {
        final currencies = await getCurrenciesUseCase();
        final defaultString =
            localStorage.getItem('currency') ??
            currencies.firstWhere(
              (object) => object == "usd",
              orElse: () => currencies[0],
            );
        emit(ObjectLoaded(currencies, defaultString));
      } catch (e) {
        emit(ObjectError('Failed Fetch Currencies'));
      }
    });
  }
}

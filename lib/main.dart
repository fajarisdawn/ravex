import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:localstorage/localstorage.dart';
import 'package:ravexchangeapp/domains/repositories/TradeRepository.dart';
import 'package:ravexchangeapp/domains/repositories/CurrencyRepository.dart';
import 'package:ravexchangeapp/domains/repositories/SymbolRepository.dart';
import 'package:ravexchangeapp/domains/usecases/TradeUseCase.dart';
import 'package:ravexchangeapp/domains/usecases/CurrencyUsecase.dart';
import 'package:ravexchangeapp/domains/usecases/SymbolUsecase.dart';
import 'package:ravexchangeapp/presentations/views/app.dart';

final getIt = GetIt.instance;
late final ValueNotifier<int> notifier;

void configureDependencies() {
  getIt.registerLazySingleton<CurrencyRepository>(
    () => CurrencyRepositoryImplementation(),
  );
  getIt.registerLazySingleton<GetCurrenciesUseCase>(
    () => GetCurrenciesUseCase(getIt<CurrencyRepository>()),
  );

  getIt.registerLazySingleton<SymbolRepository>(
    () => SymbolRepositoryImplementation(),
  );
  getIt.registerLazySingleton<SymbolsUseCase>(
    () => SymbolsUseCase(getIt<SymbolRepository>()),
  );

  getIt.registerLazySingleton<TradeRepository>(
    () => TradeRepositoryImplementation(),
  );
  getIt.registerLazySingleton<TradeUseCase>(
    () => TradeUseCase(getIt<TradeRepository>(), getIt<SymbolRepository>()),
  );
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initLocalStorage();

  configureDependencies();
  runApp(const MyApp());
}

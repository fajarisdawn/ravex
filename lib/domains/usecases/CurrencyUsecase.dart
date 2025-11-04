import 'package:ravexchangeapp/domains/repositories/CurrencyRepository.dart';

class GetCurrenciesUseCase {
  final CurrencyRepository repository;

  GetCurrenciesUseCase(this.repository);

  Future<List<String>> call() async {
    return await repository.getCurrencies();
  }
}

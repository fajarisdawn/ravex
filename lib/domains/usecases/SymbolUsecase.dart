import 'package:ravexchangeapp/domains/entities/Symbol.dart' as entity;
import 'package:ravexchangeapp/domains/repositories/SymbolRepository.dart';

class SymbolsUseCase {
  final SymbolRepository repository;

  SymbolsUseCase(this.repository);

  Future<List<entity.Symbol>> call() async {
    return await repository.getSymbols();
  }
}

import 'package:app_descuento/data/repositories/discount_repository.dart';

class ToggleFavoriteUseCase {
  final IDiscountRepository _repository;
  ToggleFavoriteUseCase(this._repository);

  Future<void> call(int id, bool currentValue) async {
    await _repository.toggleFavortie(id, !currentValue);
  }
}

import 'package:app_descuento/data/models/discount.dart';
import 'package:app_descuento/data/repositories/discount_repository.dart';

class GetFavoritesUseCase {
  final IDiscountRepository _repository;

  GetFavoritesUseCase(this._repository);

  Future<List<Discount>> call() async {
    return _repository.getFavorite();
  }
}

import 'package:app_descuento/data/models/discount.dart';
import 'package:app_descuento/domain/use_cases/delete_discount_use_case.dart';
import 'package:app_descuento/domain/use_cases/get_discount_use_case.dart';
import 'package:app_descuento/domain/use_cases/toggle_favorite_use_Case.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

enum ViewState { idle, loading, success, error }

class HomeViewModel extends ChangeNotifier {
  final GetDiscountUseCase _getDiscountUseCase;
  final ToggleFavoriteUseCase _toggleFavoriteUseCase;
  final DeleteDiscountUseCase _deleteDiscountUseCase;

  HomeViewModel({
    required GetDiscountUseCase getDiscountUseCase,
    required ToggleFavoriteUseCase toggleFavoriteUseCase,
    required DeleteDiscountUseCase deleteDiscountUseCase,
  }) : _getDiscountUseCase = getDiscountUseCase,
       _toggleFavoriteUseCase = toggleFavoriteUseCase,
       _deleteDiscountUseCase = deleteDiscountUseCase;

  ViewState _state = ViewState.idle;
  List<Discount> _discount = [];
  String _selectedCategoryId = "all";
  String _searchQuery = '';
  String? _errorMessage;

  ViewState get state => _state;
  List<Discount> get discount => _discount;
  String get selectedCategoryId => _selectedCategoryId;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  bool get isLoading => _state == ViewState.loading;

  Future<void> loadDiscount() async {
    _setState(ViewState.loading);
    try {
      _discount = await _getDiscountUseCase(
        categoryId: _selectedCategoryId,
        query: _searchQuery.isNotEmpty ? _searchQuery : null,
      );
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = 'Error al carga los descuentos: $e';
      _setState(ViewState.error);
    }
  }

  void selectCategory(String categoryId) {
    if (_selectedCategoryId == categoryId) return;
    _selectedCategoryId = categoryId;
    loadDiscount();
  }

  void onSearchChanged(String query) {
    _searchQuery = query;
    _selectedCategoryId = 'all';
    loadDiscount();
  }

  void clearSearch() {
    _searchQuery = '';
    loadDiscount();
  }

  void _setState(ViewState state) {
    _state = state;
    notifyListeners();
  }

  Future<void> toggleFavorite(int id, bool currentValue) async {
    try {
      await _toggleFavoriteUseCase(id, currentValue);
      final index = _discount.indexWhere((d) => d.id == id);
      if (index != -1) {
        _discount[index] = _discount[index].copyWith(isFavorite: !currentValue);
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = 'Error al actulizar favorito';
      notifyListeners();
    }
  }

  Future<void> deleteDiscount(int id) async {
    try {
      await _deleteDiscountUseCase(id);
      _discount.removeWhere((d) => d.id == id);
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Error al eliminar descuento';
      notifyListeners();
    }
  }
}

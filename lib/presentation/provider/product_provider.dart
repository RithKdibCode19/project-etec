import 'package:flutter/foundation.dart';
import 'package:frontend_project/data/models/product.dart';
import 'package:frontend_project/data/services/api_service.dart';

class ProductProvider extends ChangeNotifier{
  List<Product> _product = [];
  bool _isLoading = false;
  String? _errorMessage;

  // getter
  List<Product> get product => _product;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProduct()async{
    _isLoading = true;
    notifyListeners();
    try {
      _product = await ApiService.getProducts();
    } catch (e) {
      _product = [];
      _errorMessage = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
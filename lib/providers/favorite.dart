import 'package:flutter/material.dart';
import 'package:wanriteyo/models/recipeModel.dart';

class FavoriteProvider extends ChangeNotifier {
  final List<Recette> _favorites = [];

  List<Recette> get favorites => _favorites;

  int get count => _favorites.length;

  bool isFavorite(Recette recette) {
    return _favorites.any((r) => r.id == recette.id);
  }

  void toggleFavorite(Recette recette) {
    if (isFavorite(recette)) {
      _favorites.removeWhere((r) => r.id == recette.id);
    } else {
      _favorites.add(recette);
    }
    notifyListeners();
  }

  void clear() {
    _favorites.clear();
    notifyListeners();
  }
}

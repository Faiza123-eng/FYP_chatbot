import 'package:flutter/material.dart';

class FavoritesProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _favorites = [];

  List<Map<String, dynamic>> get favorites => _favorites;

  bool isFavorite(Map<String, dynamic> exercise) {
    return _favorites.any((e) => e['title'] == exercise['title']);
  }

  void toggleFavorite(Map<String, dynamic> exercise) {
    final exists = isFavorite(exercise);
    if (exists) {
      _favorites.removeWhere((e) => e['title'] == exercise['title']);
    } else {
      _favorites.add(exercise);
    }
    notifyListeners();
  }
}

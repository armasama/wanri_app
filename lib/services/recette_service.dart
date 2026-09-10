// import 'dart:convert';
// import 'package:flutter/services.dart';
// import 'package:wanriteyo/models/recipeModel.dart';

// class RecetteService {
//   Future<List<Recette>> chargerRecettes() async {
//     final data = await rootBundle.loadString('assets/recettes.json');
//     final List decoded = json.decode(data);
//     return decoded.map((e) => Recette.fromJson(e)).toList();
//   }

//   List<Recette> filtrerParCategorie(List<Recette> recettes, String categorie) {
//     return recettes
//         .where((r) => r.categorie.toLowerCase() == categorie.toLowerCase())
//         .toList();
//   }

//   List<Recette> filtrerParIngredient(List<Recette> recettes, String motCle) {
//     return recettes
//         .where((r) => r.ingredients
//             .any((ing) => ing.nom.toLowerCase().contains(motCle.toLowerCase())))
//         .toList();
//   }

//   List<Recette> rechercheGlobale(List<Recette> recettes, String query) {
//     final q = query.toLowerCase();
//     return recettes
//         .where((r) =>
//             r.titre.toLowerCase().contains(q) ||
//             r.categorie.toLowerCase().contains(q) ||
//             r.ingredients.any((ing) =>
//                 ing.nom.toLowerCase().contains(q) ||
//                 ing.quantite.toLowerCase().contains(q)))
//         .toList();
//   }
// }


import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:wanriteyo/models/recipeModel.dart';

class RecetteService extends GetxService {
  // ============================================================
  // CACHE
  // ============================================================
  List<Recette>? _cachedRecettes;
  
  /// 🔹 Retourne la liste des recettes (avec cache)
  Future<List<Recette>> chargerRecettes({bool forceRefresh = false}) async {
    // 🔹 Retourner le cache si disponible
    if (_cachedRecettes != null && !forceRefresh) {
      return _cachedRecettes!;
    }
    
    try {
      final data = await rootBundle.loadString('assets/recettes.json');
      final List decoded = json.decode(data);
      _cachedRecettes = decoded.map((e) => Recette.fromJson(e)).toList();
      return _cachedRecettes!;
    } catch (e) {
      // 🔹 En cas d'erreur, retourner une liste vide
      print('Erreur lors du chargement des recettes : $e');
      return [];
    }
  }

  /// 🔹 Réinitialiser le cache
  void clearCache() {
    _cachedRecettes = null;
  }

  // ============================================================
  // RECHERCHE PAR ID
  // ============================================================
  Future<Recette?> getRecetteById(int id) async {
    final recettes = await chargerRecettes();
    try {
      return recettes.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }

  // ============================================================
  // FILTRES
  // ============================================================

  /// 🔹 Filtrer par catégorie
  List<Recette> filtrerParCategorie(
    List<Recette> recettes,
    String categorie, {
    bool exactMatch = false,
  }) {
    final c = _normalizeString(categorie);
    
    return recettes.where((r) {
      final cat = _normalizeString(r.categorie);
      return exactMatch ? cat == c : cat.contains(c);
    }).toList();
  }

  /// 🔹 Filtrer par ingrédient
  List<Recette> filtrerParIngredient(
    List<Recette> recettes,
    String motCle,
  ) {
    final m = _normalizeString(motCle);
    
    return recettes.where((r) {
      return r.ingredients.any((ing) {
        return _normalizeString(ing.nom).contains(m);
      });
    }).toList();
  }

  /// 🔹 Recherche globale
  List<Recette> rechercheGlobale(
    List<Recette> recettes,
    String query,
  ) {
    if (query.isEmpty) return recettes;
    
    final q = _normalizeString(query);
    
    return recettes.where((r) {
      return _normalizeString(r.titre).contains(q) ||
          _normalizeString(r.categorie).contains(q) ||
          r.ingredients.any((ing) {
            return _normalizeString(ing.nom).contains(q) ||
                _normalizeString(ing.quantite).contains(q);
          });
    }).toList();
  }

  // ============================================================
  // TRI
  // ============================================================

  /// 🔹 Trier les recettes par titre (A-Z)
  List<Recette> trierParNom(List<Recette> recettes, {bool ascendant = true}) {
    final sorted = List<Recette>.from(recettes);
    sorted.sort((a, b) {
      return ascendant
          ? a.titre.compareTo(b.titre)
          : b.titre.compareTo(a.titre);
    });
    return sorted;
  }

  /// 🔹 Trier par temps de préparation (du plus rapide au plus lent)
  List<Recette> trierParTempsPreparation(List<Recette> recettes) {
    final sorted = List<Recette>.from(recettes);
    sorted.sort((a, b) {
      final timeA = _extractMinutes(a.tempsPreparation);
      final timeB = _extractMinutes(b.tempsPreparation);
      return timeA.compareTo(timeB);
    });
    return sorted;
  }

  /// 🔹 Trier par temps total (préparation + cuisson)
  List<Recette> trierParTempsTotal(List<Recette> recettes) {
    final sorted = List<Recette>.from(recettes);
    sorted.sort((a, b) {
      final totalA = _extractMinutes(a.tempsPreparation) +
          _extractMinutes(a.tempsCuisson);
      final totalB = _extractMinutes(b.tempsPreparation) +
          _extractMinutes(b.tempsCuisson);
      return totalA.compareTo(totalB);
    });
    return sorted;
  }

  // ============================================================
  // STATISTIQUES
  // ============================================================

  /// 🔹 Récupérer toutes les catégories uniques
  Future<List<String>> getCategories() async {
    final recettes = await chargerRecettes();
    final categories = recettes.map((r) => r.categorie).toSet().toList();
    categories.sort();
    return categories;
  }

  /// 🔹 Compter les recettes par catégorie
  Future<Map<String, int>> getCategoriesCount() async {
    final recettes = await chargerRecettes();
    final Map<String, int> count = {};
    for (final r in recettes) {
      count[r.categorie] = (count[r.categorie] ?? 0) + 1;
    }
    return count;
  }

  /// 🔹 Obtenir des recettes aléatoires
  Future<List<Recette>> getRandomRecettes({int count = 5}) async {
    final recettes = await chargerRecettes();
    final shuffled = List<Recette>.from(recettes)..shuffle();
    return shuffled.take(count).toList();
  }

  /// 🔹 Obtenir les recettes les plus rapides
  Future<List<Recette>> getQuickRecettes({int count = 5}) async {
    final recettes = await chargerRecettes();
    final sorted = trierParTempsTotal(recettes);
    return sorted.take(count).toList();
  }

  // ============================================================
  // UTILITAIRES PRIVÉS
  // ============================================================

  /// 🔹 Normaliser une chaîne (minuscules + sans accents)
  String _normalizeString(String input) {
    return input
        .toLowerCase()
        .replaceAll('é', 'e')
        .replaceAll('è', 'e')
        .replaceAll('ê', 'e')
        .replaceAll('ë', 'e')
        .replaceAll('à', 'a')
        .replaceAll('â', 'a')
        .replaceAll('î', 'i')
        .replaceAll('ï', 'i')
        .replaceAll('ô', 'o')
        .replaceAll('ö', 'o')
        .replaceAll('û', 'u')
        .replaceAll('ù', 'u')
        .replaceAll('ç', 'c')
        .replaceAll(' ', '');
  }

  /// 🔹 Extraire les minutes d'une chaîne (ex: "15 min" ou "1h 30min")
  int _extractMinutes(String input) {
    final hExp = RegExp(r'(\d+)\s*h');
    final mExp = RegExp(r'(\d+)\s*min|\b(\d+)\b');

    int hours = 0;
    int minutes = 0;

    final hMatch = hExp.firstMatch(input);
    if (hMatch != null) hours = int.parse(hMatch.group(1)!);

    final mMatch = mExp.firstMatch(input.replaceAll(hExp, ''));
    if (mMatch != null) {
      minutes = int.parse(mMatch.group(1) ?? mMatch.group(2)!);
    }

    return hours * 60 + minutes;
  }
}
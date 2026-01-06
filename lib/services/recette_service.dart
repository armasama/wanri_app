import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:wanriteyo/models/recipeModel.dart';


class RecetteService {
  Future<List<Recette>> chargerRecettes() async {
    final data = await rootBundle.loadString('assets/recettes.json');
    final List decoded = json.decode(data);
    return decoded.map((e) => Recette.fromJson(e)).toList();
  }

  List<Recette> filtrerParCategorie(List<Recette> recettes, String categorie) {
    return recettes
        .where((r) => r.categorie.toLowerCase() == categorie.toLowerCase())
        .toList();
  }

  List<Recette> filtrerParIngredient(List<Recette> recettes, String motCle) {
    return recettes
        .where((r) => r.ingredients
            .any((ing) => ing.nom.toLowerCase().contains(motCle.toLowerCase())))
        .toList();
  }

  List<Recette> rechercheGlobale(List<Recette> recettes, String query) {
    final q = query.toLowerCase();
    return recettes
        .where((r) =>
            r.titre.toLowerCase().contains(q) ||
            r.categorie.toLowerCase().contains(q) ||
            r.ingredients.any((ing) =>
                ing.nom.toLowerCase().contains(q) ||
                ing.quantite.toLowerCase().contains(q)))
        .toList();
  }
}

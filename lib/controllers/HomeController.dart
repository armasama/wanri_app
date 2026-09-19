import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wanriteyo/models/recipeModel.dart';

class HomeController extends GetxController {
  // ================= OBSERVABLES =================
  final RxBool loading = false.obs;
  final RxBool isDark = false.obs;
  final RxBool favoritesLoaded = false.obs;
  final RxList<Recette> myFavorites = <Recette>[].obs;

  // ================= CONTROLLERS =================
  final TextEditingController textEditingController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  // ================= STORAGE =================
  final GetStorage storage = GetStorage();

  // ================= LIFECYCLE =================
  @override
  void onInit() {
    super.onInit();
    loadFavorites();
    _loadTheme();
  }

  @override
  void onReady() {
    textEditingController.clear();
    searchFocusNode.unfocus();
    super.onReady();
  }

  @override
  void onClose() {
    searchFocusNode.unfocus();
    searchFocusNode.dispose();
    textEditingController.dispose();
    super.onClose();
  }

  // ================= THEME =================
  void _loadTheme() {
    final dark = storage.read("isdark");
    isDark.value = dark ?? false;
  }

  void toggleTheme(bool value) {
    isDark.value = value;
    storage.write("isdark", value);
    // Note : Le thème est géré par le ThemeProvider
    // Mais on garde cette valeur pour la cohérence
  }

  // ================= FAVORIS =================
  void saveFavorites() {
    final data = myFavorites.map((r) => r.toJson()).toList();
    storage.write("favorites", data);
  }

  void loadFavorites() {
    try {
      final data = storage.read<List>("favorites");
      if (data != null && data.isNotEmpty) {
        myFavorites.value = data
            .map((e) => Recette.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      print("Erreur lors du chargement des favoris: $e");
      myFavorites.clear();
    }
    favoritesLoaded.value = true;
  }

  bool isFavorite(Recette recette) {
    return myFavorites.any((r) => r.id == recette.id);
  }

  void toggleFavorite(Recette recette) {
    if (isFavorite(recette)) {
      myFavorites.removeWhere((r) => r.id == recette.id);
    } else {
      myFavorites.add(recette);
    }
    saveFavorites();
  }

  void clearFavorites() {
    myFavorites.clear();
    saveFavorites();
  }

  int get favoritesCount => myFavorites.length;
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:get_storage/get_storage.dart';
import 'package:wanriteyo/models/recipeModel.dart';

class HomeController extends GetxController {
  RxBool loading = false.obs;
  RxBool isDark = false.obs;
  RxBool favoritesLoaded = false.obs;

  final RxList<Recette> myFavorites = <Recette>[].obs;
  final storage = GetStorage();

  final TextEditingController textEditingController = TextEditingController();
  final FocusNode searchFocusNode = FocusNode();

  @override
  void onInit() {
    super.onInit();

    loadFavorites();

    final dark = storage.read("isdark");
    isDark.value = dark ?? false;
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

  // ================= FAVORIS =================

  void saveFavorites() {
    final data = myFavorites.map((r) => r.toJson()).toList();
    storage.write("favorites", data);
  }

  // void loadFavorites() {
  //   final data = storage.read<List>("favorites");
  //   if (data != null) {
  //     myFavorites.value = data
  //         .map((e) => Recette.fromJson(Map<String, dynamic>.from(e)))
  //         .toList();
  //   }
  // }
  void loadFavorites() {
    final data = storage.read<List>("favorites");
    if (data != null) {
      myFavorites.value = data
          .map((e) => Recette.fromJson(Map<String, dynamic>.from(e)))
          .toList();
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
}

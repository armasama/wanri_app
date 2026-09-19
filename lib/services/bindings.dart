
import 'package:get/get.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/controllers/RecipeController.dart';
import 'package:wanriteyo/services/recette_service.dart';

class myBindings implements Bindings {
  @override
  void dependencies() {
    // ============================================================
    // 🔹 SERVICES (instanciés une seule fois)
    // ============================================================
    Get.lazyPut<RecetteService>(
      () => RecetteService(),
      fenix: true,
    );

    // ============================================================
    // 🔹 CONTROLEURS
    // ============================================================
    // HomeController - Gestion des favoris et recherche
    Get.lazyPut<HomeController>(
      () => HomeController(),
      fenix: true,
    );

    // RecipeController - Gestion des recettes (si nécessaire)
    Get.lazyPut<RecipeController>(
      () => RecipeController(),
      fenix: true,
    );
  }
}
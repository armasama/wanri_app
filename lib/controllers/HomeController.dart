import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/main.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/providers/favorite.dart';

class HomeController extends GetxController {
  RxMap<dynamic, dynamic> Products = {}.obs;
  RxBool loading = false.obs;
  RxList MyFavorites = [].obs;
  RxBool IsDark = false.obs;
  RxBool dietBalanced = false.obs;
  RxBool dietHighFiber = false.obs;
  RxBool dietHighProtein = false.obs;
  RxBool dietLowCarb = false.obs;
  RxBool dietLowFat = false.obs;
  RxBool dietLowSodium = false.obs;

  RxBool healthFreeAlcohol = false.obs;
  RxBool healthEggFree = false.obs;
  RxBool healthFishFree = false.obs;
  RxBool healthGlutenFree = false.obs;
  RxBool healthNoOil = false.obs;
  RxBool healthVegetarian = false.obs;

  TextEditingController textEditingController = TextEditingController();
  RxList Categories = [
    {
      'name': "arabic",
      "image-url":
          "https://media.istockphoto.com/id/1175505781/photo/arabic-and-middle-eastern-dinner-table-hummus-tabbouleh-salad-fattoush-salad-pita-meat-kebab.webp?b=1&s=170667a&w=0&k=20&c=jJcxIb1PSbQ6pH3RjQVd4luCe4ixYqRM9HSriJfWaZc="
    },
    {
      'name': "german",
      "image-url":
          "https://blog.wego.com/wp-content/uploads/Schnitzel_qfryve.jpg"
    },
    {
      'name': "burgers",
      "image-url":
          "https://www.tastingtable.com/img/gallery/what-makes-restaurant-burgers-taste-different-from-homemade-burgers-upgrade/l-intro-1662064407.jpg"
    },
    {
      'name': "pizza",
      "image-url":
          "https://hips.hearstapps.com/hmg-prod/images/classic-cheese-pizza-recipe-2-64429a0cb408b.jpg?crop=0.6666666666666667xw:1xh;center,top&resize=1200:*"
    },
    {
      'name': "sandwich",
      "image-url":
          "https://food-images.files.bbci.co.uk/food/recipes/tiktok_breakfast_42301_16x9.jpg"
    },
    {
      'name': "indian",
      "image-url":
          "https://sandinmysuitcase.com/wp-content/uploads/2021/01/Popular-Indian-Food-Dishes.jpg.webp"
    },
    {
      'name': "Turkish",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "american",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "asian",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "british",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "central europe",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "chinese",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "eastern europe",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "french",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "greek",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "italian",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "japanese",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "korean",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "kosher",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "mediterranean",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "mexican",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "middle eastern",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "nordic",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "south american",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "south east asian",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
    {
      'name': "world",
      "image-url":
          "https://www.bodrumnyc.com/hubfs/Imported_Blog_Media/Turkish-Food.jpg"
    },
  ].obs;

  @override
  void onInit() {
    super.onInit();
loadFavorites();
    loading.value = true;

    GetStorage().read("isdark") == null
        ? IsDark.value = false
        : IsDark.value = GetStorage().read("isdark");

    var f = GetStorage().read("favorites");

    if (f != null) {
      MyFavorites.value = f;
    }

    GetStorage().save();

    loading.value = false;
  }

  final FocusNode searchFocusNode = FocusNode();

  @override
  void onReady() {
    textEditingController.clear();
    searchFocusNode.unfocus();
    super.onReady();
  }

  @override
  void onClose() {
    searchFocusNode.dispose();
    searchFocusNode.unfocus();
    searchFocusNode.dispose();
    textEditingController.dispose();
    super.onClose();
  }

  // void RemoveFromStorage(Map<dynamic, dynamic> recipe) {
  //   MyFavorites.remove(recipe);
  //   GetStorage().write("favorites", MyFavorites);
  //   GetStorage().save();
  // }

  // // ignore: non_constant_identifier_names
  // void AddToStorage(Map<dynamic, dynamic> recipe) {
  //   MyFavorites.add(recipe);
  //   GetStorage().write("favorites", MyFavorites);
  //   GetStorage().save();
  // }

  final RxList<Recette> myFavorites = <Recette>[].obs;
  final storage = GetStorage();

 



  void saveFavorites() {
    final data = myFavorites.map((r) => r.toJson()).toList();
    storage.write("favorites", data);
  }

  void loadFavorites() {
    final data = storage.read<List>("favorites");
    if (data != null) {
      myFavorites.value = data
          .map((e) => Recette.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
  }

 bool isFavorite(Recette recette) {
    return myFavorites.any((r) => r.id == recette.id);
  }

 /// ⭐ MÉTHODE CLÉ (GetX + Provider synchronisés)
  void toggleFavorite(BuildContext context, Recette recette) {
    if (isFavorite(recette)) {
      myFavorites.removeWhere((r) => r.id == recette.id);
    } else {
      myFavorites.add(recette);
    }

    // 🔥 Synchronisation avec Provider (badge)
    Provider.of<FavoriteProvider>(
      context,
      listen: false,
    ).toggleFavorite(recette);

    myFavorites.refresh();
  }

  void clearFavorites(BuildContext context) {
    myFavorites.clear();

    Provider.of<FavoriteProvider>(
      context,
      listen: false,
    ).clear();

    myFavorites.refresh();
    }
  void ToggleTheme(bool value) {
    GetStorage().write("isdark", value);
    GetStorage().save();
    Get.changeTheme(
        GetStorage().read('isdark') == true ? myThemeDark : myTheme);
    IsDark.value = value;
    update();

    refresh();
  }
}

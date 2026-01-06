import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/config/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/screens/constants.dart';


class RecipePage extends StatelessWidget {
  final HomeController _homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    final Recette recette = Get.arguments as Recette;

    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.black,
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          recette.titre.tr,
          style: TextStyle(
            color: isDarkMode ? Colors.white : primaryColor,
            fontSize: 24,
          ),
        ),
      ),
      body: SafeArea(
        child: Scrollbar(
          child: SingleChildScrollView(
           // padding: const EdgeInsets.all(10),
            padding: const EdgeInsets.fromLTRB(
                10,
                10,
                10,
                20, // 🔥 IMPORTANT : espace pour la navbar
              ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image principale
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: // Image principale + bouton favoris
                      Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          recette.image,
                          width: double.infinity,
                          height: 250,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 10,
                        right: 10,
                        child: Obx(() {
                          final isFavorite =
                              _homeController.myFavorites.contains(recette);

                          return Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: IconButton(
                              icon: Icon(
                                isFavorite
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color:
                                    isFavorite ? secondaryColor : Colors.black,
                                size: 28,
                              ),
                              onPressed: () {
                                if (isFavorite) {
                                  _homeController.removeFromFavorites(recette);
                                } else {
                                  _homeController.addToFavorites(recette);
                                }
                              },
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // Temps & Catégorie
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text("Temps de préparation "),
                        _infoChip(Icons.timer, recette.tempsPreparation),
                      ],
                    ),
                    Column(
                      children: [
                        Text("Catégorie"),
                        _infoChip(Icons.restaurant, recette.categorie),
                      ],
                    ),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text("Temps de cuisson "),
                        _infoChip(Icons.timer, recette.tempsCuisson),
                      ],
                    ),
                    
                  ],
                ),

                const SizedBox(height: 20),
                // Ingrédients

                Center(
                  child: Text(
                    "Ingrédients",
                    style: context.textTheme.displayLarge!.copyWith(
                      fontSize: 26,
                      color: isDarkMode ? Colors.white : primaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                ...recette.ingredients.asMap().entries.map((entry) {
                  int i = entry.key;
                  var ingredient = entry.value;

                  return Card(
                    elevation: 4,
                    margin:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 14),
                      child: Row(
                        children: [
                          // Numéro
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: primaryColor,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                "${i + 1}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          // Texte ingrédient
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ingredient.nom,
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: isDarkMode
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  ingredient.quantite,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: isDarkMode
                                        ? Colors.grey.shade400
                                        : Colors.grey.shade700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 20),
                // Étapes

                Center(
                  child: Text(
                    "Étapes de préparation",
                    style: context.textTheme.displayLarge!.copyWith(
                      fontSize: 26,
                      color: isDarkMode ? Colors.white : primaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                ...recette.etapes.asMap().entries.map((entry) {
                  int index = entry.key;
                  String etape = entry.value;

                  return Card(
                    elevation: 4,
                    margin:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          vertical: 14, horizontal: 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Numéro de l'étape
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: secondaryColor,
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                "${index + 1}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          // Texte de l'étape
                          Expanded(
                            child: Text(
                              etape,
                              style: TextStyle(
                                fontSize: 15.5,
                                height: 1.5,
                                color: isDarkMode ? Colors.white : Colors.black,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String text) {
    return Chip(
      backgroundColor: primaryColor,
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white, size: 20),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

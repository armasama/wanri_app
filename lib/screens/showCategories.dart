import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/config/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/services/recette_service.dart';
import 'package:wanriteyo/screens/constants.dart';

class AllCategories extends StatelessWidget {
  final RecetteService _service = RecetteService();

  final Map<String, String> categoryImages = {
    'Plat principal': 'assets/image/prin.jpg',
    'Accompagnement': 'assets/image/abloo.png',
    'Sauce': 'assets/image/sau.jpg',
    'Dessert': 'assets/image/des.jpg',
    'Entrée': 'assets/image/entree.jpg',
    'Snacks': 'assets/image/tale.jpg',
  };

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return FutureBuilder<List<Recette>>(
      future: _service.chargerRecettes(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text('Erreur : ${snapshot.error}')),
          );
        }

        final recettes = snapshot.data ?? [];

        // Extraire les catégories uniques
        final categories = recettes.map((r) => r.categorie).toSet().toList();

        return Scaffold(
          appBar: AppBar(
            iconTheme: IconThemeData(
              color: isDarkMode ? Colors.white : Colors.black,
            ),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
          body: SafeArea(
            child: Scrollbar(
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 10),
                 padding: const EdgeInsets.fromLTRB(
                0,
                0,
                0,
                20, // 🔥 IMPORTANT : espace pour la navbar
              ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin:
                          const EdgeInsets.only(top: 10, left: 10, bottom: 10),
                      child: Text(
                        "Catégories",
                        style: context.textTheme.displayLarge!.copyWith(
                          fontSize: 30,
                          color: isDarkMode ? Colors.white : primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: GridView.builder(
                        itemCount: categories.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 4.0,
                          mainAxisSpacing: 4.0,
                        ),
                        itemBuilder: (context, index) {
                          final category = categories[index];
                          final image = categoryImages[category] ??
                              'assets/images/default.jpg';

                          return GestureDetector(
                            onTap: () {
                              Get.toNamed(
                                '/searchCategory',
                                arguments: {
                                  "type": "categorie",
                                  "value": category,
                                },
                              );
                            },
                            child: Container(
                              margin: const EdgeInsets.all(5),
                              width: 200,
                              child: Stack(
                                children: [
                                  Container(
                                    width: 200,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      image: DecorationImage(
                                        colorFilter: ColorFilter.mode(
                                            Colors.black38, BlendMode.darken),
                                        fit: BoxFit.cover,
                                        image: AssetImage(image),
                                      ),
                                    ),
                                  ),
                                  Center(
                                    child: Text(
                                      category.tr,
                                      textAlign: TextAlign.center,
                                      style: context.textTheme.displayLarge!
                                          .copyWith(
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        color: thirdColor,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

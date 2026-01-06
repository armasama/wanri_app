import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/config/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/services/recette_service.dart';
import 'package:wanriteyo/screens/constants.dart';

class RecettesParCategorie extends StatelessWidget {
  
  final RecetteService _recetteService = RecetteService();

  // @override
  // Widget build(BuildContext context) {

  //    final themeProvider = Provider.of<ThemeProvider>(context);
  //   bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
  //   final String selectedCategory = Get.arguments ?? "";

  //   return Scaffold(
  //     appBar: AppBar(
  //       iconTheme: IconThemeData(
  //         color: isDarkMode ? Colors.white : Colors.black,
  //       ),
  //       backgroundColor: Colors.transparent,
  //       elevation: 0,
  //     ),
  //     body: FutureBuilder<List<Recette>>(
  //       future: _recetteService.chargerRecettes(),
  //       builder: (context, snapshot) {
  //         if (snapshot.connectionState == ConnectionState.waiting) {
  //           return const Center(child: CircularProgressIndicator(color: primaryColor));
  //         } else if (snapshot.hasError) {
  //           return Center(child: Text("Erreur de chargement : ${snapshot.error}"));
  //         } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
  //           return const Center(child: Text("Aucune recette disponible."));
  //         }

  //         final toutesLesRecettes = snapshot.data!;
  //         final recettesFiltrees = toutesLesRecettes
  //             .where((r) => r.categorie.toLowerCase() == selectedCategory.toLowerCase())
  //             .toList();

  //         if (recettesFiltrees.isEmpty) {
  //           return const Center(child: Text("Aucune recette trouvée dans cette catégorie."));
  //         }

  //         return Column(
  //           crossAxisAlignment: CrossAxisAlignment.start,
  //           children: [
  //             Container(
  //               margin: const EdgeInsets.all(16),
  //               child: Text(
  //                 "Recettes ${selectedCategory.tr}",
  //                 style: context.textTheme.displayLarge!.copyWith(
  //                   fontSize: 28,
  //                   color: isDarkMode ? Colors.white : primaryColor,
  //                 ),
  //               ),
  //             ),
  //             Expanded(
  //               child: GridView.builder(
  //                 padding: const EdgeInsets.symmetric(horizontal: 8),
  //                 itemCount: recettesFiltrees.length,
  //                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
  //                   crossAxisCount: 2,
  //                   crossAxisSpacing: 6,
  //                   mainAxisSpacing: 10,
  //                 ),
  //                 itemBuilder: (context, index) {
  //                   final recette = recettesFiltrees[index];
  //                   return GestureDetector(
  //                     onTap: () {
  //                       Get.toNamed("/recipepage", arguments: recette);
  //                     },
  //                     child: Container(
  //                       decoration: BoxDecoration(
  //                         borderRadius: BorderRadius.circular(15),
  //                         color: Colors.grey.shade200,
  //                       ),
  //                       child: Column(
  //                         crossAxisAlignment: CrossAxisAlignment.start,
  //                         children: [
  //                           Expanded(
  //                             child: ClipRRect(
  //                               borderRadius: const BorderRadius.only(
  //                                 topLeft: Radius.circular(15),
  //                                 topRight: Radius.circular(15),
  //                               ),
  //                               child: Image.asset(
  //                                 recette.image,
  //                                 fit: BoxFit.cover,
  //                                 width: double.infinity,
  //                               ),
  //                             ),
  //                           ),
  //                           Padding(
  //                             padding: const EdgeInsets.all(8.0),
  //                             child: Text(
  //                               recette.titre,
  //                               style: context.textTheme.bodyLarge!.copyWith(
  //                                 fontWeight: FontWeight.bold,
  //                                 fontSize: 16,
  //                               ),
  //                               maxLines: 2,
  //                               overflow: TextOverflow.ellipsis,
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   );
  //                 },
  //               ),
  //             ),
  //           ],
  //         );
  //       },
  //     ),
  //   );
  // }


 @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    final args = Get.arguments as Map<String, dynamic>;
    final String type = args["type"];
    final String value = args["value"];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.black,
        ),
      ),
      body: FutureBuilder<List<Recette>>(
        future: _recetteService.chargerRecettes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: primaryColor),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Aucune recette disponible"));
          }

          final toutesLesRecettes = snapshot.data!;
          List<Recette> recettesFiltrees = [];

          if (type == "categorie") {
            recettesFiltrees =
                _recetteService.filtrerParCategorie(toutesLesRecettes, value);
          } else {
            recettesFiltrees =
                _recetteService.rechercheGlobale(toutesLesRecettes, value);
          }

          if (recettesFiltrees.isEmpty) {
            return Center(
              child: Text(
                "Aucun résultat pour \"$value\"",
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  type == "categorie"
                      ? "Recettes ${value.tr}"
                      : "Résultats pour \"$value\"",
                  style: context.textTheme.displayLarge!.copyWith(
                    fontSize: 26,
                    color: isDarkMode ? Colors.white : primaryColor,
                  ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                //  padding: const EdgeInsets.symmetric(horizontal: 8),
                
                 padding: const EdgeInsets.fromLTRB(
                10,
                10,
                10,
                20,
              ),
                  itemCount: recettesFiltrees.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final recette = recettesFiltrees[index];
                    return GestureDetector(
                      onTap: () {
                        Get.toNamed("/recipepage", arguments: recette);
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(15),
                                ),
                                child: Image.asset(
                                  recette.image,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                recette.titre,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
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
          );
        },
      ),
    );
  }




}

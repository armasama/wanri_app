// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:wanriteyo/controllers/HomeController.dart';
// import 'package:wanriteyo/screens/constants.dart';

// class QuickRecipesWidget extends StatelessWidget {
//   final HomeController _homeController = Get.find();

//   @override
//   Widget build(BuildContext context) {
//     return Obx(() {
//       // Vérifiez que Products['hits'] n'est pas nul
//       final hits = _homeController.Products['hits'] ?? [];

//       // Filtrer les recettes en moins de 20 minutes
//       final quickRecipes = hits.where((recipe) {
//         // Assurez-vous que totalTime est un nombre valide
//         final totalTime = recipe['recipe']['totalTime'];
//         return totalTime is num && totalTime <= 20; // Vérifiez le type ici
//       }).toList();

//       return Container(
//         height: 250, // Hauteur du bloc
//         child: ListView.builder(
//           scrollDirection: Axis.horizontal,
//           itemCount: quickRecipes.length,
//           itemBuilder: (context, index) {
//             final recipe = quickRecipes[index];
//             final totalTime = recipe['recipe']['totalTime']; // Définir totalTime ici

//             return GestureDetector(
//               onTap: () {
//                 Get.toNamed("/recipepage", arguments: recipe);
//               },
//               child: Container(
//                 width: 200,
//                 margin: const EdgeInsets.symmetric(horizontal: 5),
//                 decoration: BoxDecoration(
//                   color: Colors.grey.shade300,
//                   borderRadius: BorderRadius.circular(15),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Image de la recette
//                     Container(
//                       width: double.infinity,
//                       height: 150,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           fit: BoxFit.cover,
//                           image: NetworkImage(recipe['recipe']['images']['REGULAR']['url']),
//                         ),
//                         borderRadius: const BorderRadius.only(
//                           topLeft: Radius.circular(15),
//                           topRight: Radius.circular(15),
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Text(
//                         recipe['recipe']['label'],
//                         style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                       child: Text(
//                         'Temps: ${totalTime.toString()} min',
//                         style: TextStyle(color: Colors.black),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       );
//     });
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wanriteyo/utils/duration.dart';
import '../recipeModel.dart';


class QuickRecipes10Min extends StatelessWidget {
  final List<Recette> recettes;

  /// [recettes] : la liste complète déjà chargée (ex. controller.recettes)
  const QuickRecipes10Min({required this.recettes, super.key});

  @override
  Widget build(BuildContext context) {
    // Filtre « ≤ 10 min »
    final rapides = recettes
        .where((r) => minutesFromString(r.tempsPreparation) <= 10)
        .toList();

    if (rapides.isEmpty) {
      return const SizedBox(
        height: 120,
        child: Center(child: Text('Aucune recette en ≤ 10 min 😅')),
      );
    }

    return SizedBox(
      height: 275,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: rapides.length > 5 ? 5 : rapides.length,
        itemBuilder: (context, index) {
          final recette = rapides[index];
          return GestureDetector(
            onTap: () => Get.toNamed('/recipepage', arguments: recette),
            child: Container(
              width: 200,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                image: DecorationImage(
                  image: AssetImage(recette.image),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    Colors.black.withOpacity(0.5),
                    BlendMode.darken,
                  ),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      recette.titre,
                      style: context.textTheme.titleLarge!.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time,
                            color: Colors.white, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          '${minutesFromString(recette.tempsPreparation)} min',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllRecipesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Récupérer les recettes passées en argument
    final recipes = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Toutes les recettes"),
      ),
      body: recipes != null && recipes.isNotEmpty
          ? ListView.builder(
              itemCount: recipes.length,
              itemBuilder: (context, index) {
                final recipe = recipes[index]['recipe'];
                return GestureDetector(
                  onTap: () {
                    Get.toNamed("/recipepage", arguments:  {
                  'recipe': recipe, // Passez l'objet de la recette à RecipePage
                }, );
                  },
                  child: Card(
                    margin: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        // Image de la recette
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: NetworkImage(recipe['images']['REGULAR']
                                  ['url']),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Détails de la recette
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                recipe['label'],
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "${recipe['totalTime']} min | ${recipe['yield']} personnes",
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            )
          : const Center(
              child: Text("Aucune recette disponible"),
            ),
    );
  }
}

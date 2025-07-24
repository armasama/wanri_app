import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wanriteyo/recipeModel.dart'; // Assure-toi que ton modèle est bien importé


class AllRecipesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<Recette> recettes = Get.arguments;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Toutes les recettes"),
      ),
      // ignore: unnecessary_null_comparison
      body: recettes != null && recettes.isNotEmpty
          ? ListView.builder(
              itemCount: recettes.length,
              itemBuilder: (context, index) {
                final recette = recettes[index];

                return GestureDetector(
                  onTap: () {
                    Get.toNamed("/recipepage", arguments: recette);
                  },
                  child: Card(
                    margin: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        // Image
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            image: DecorationImage(
                              image: AssetImage(recette.image),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Infos
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                recette.titre,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                recette.categorie,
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

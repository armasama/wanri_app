import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/screens/constants.dart';

class QuickRecipesWidget extends StatelessWidget {
  final HomeController _homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      // Vérifiez que Products['hits'] n'est pas nul
      final hits = _homeController.Products['hits'] ?? [];

      // Filtrer les recettes en moins de 20 minutes
      final quickRecipes = hits.where((recipe) {
        // Assurez-vous que totalTime est un nombre valide
        final totalTime = recipe['recipe']['totalTime'];
        return totalTime is num && totalTime <= 20; // Vérifiez le type ici
      }).toList();

      return Container(
        height: 250, // Hauteur du bloc
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: quickRecipes.length,
          itemBuilder: (context, index) {
            final recipe = quickRecipes[index];
            final totalTime = recipe['recipe']['totalTime']; // Définir totalTime ici

            return GestureDetector(
              onTap: () {
                Get.toNamed("/recipepage", arguments: recipe);
              },
              child: Container(
                width: 200,
                margin: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image de la recette
                    Container(
                      width: double.infinity,
                      height: 150,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(recipe['recipe']['images']['REGULAR']['url']),
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        recipe['recipe']['label'],
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        'Temps: ${totalTime.toString()} min',
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );
    });
  }
}

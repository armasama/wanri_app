import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:wanriteyo/screens/constants.dart';


// 🔹 VERSION WIDGET (recommandée)
class IngredientsWidget extends StatelessWidget {
  final bool isDarkMode;
  final List ingredients;

  const IngredientsWidget({
    super.key,
    required this.isDarkMode,
    required this.ingredients,
  });

  @override
  Widget build(BuildContext context) {
    return ingredientsGridView(
      isDarkMode: isDarkMode,
      ingredients: ingredients,
    );
  }
}




Widget ingredientsGridView({
  required bool isDarkMode,
  required List ingredients,
}) {
  return GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    itemCount: ingredients.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      childAspectRatio: 1.6, // 🔥 PLUS HAUT = moins d’overflow
    ),
    itemBuilder: (context, index) {
      final ingredient = ingredients[index];

      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔢 Numéro
              Container(
                width: 26,
                height: 26,
                decoration: const BoxDecoration(
                  color: primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    "${index + 1}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 2),

              // 🔹 Nom (contrôlé)
              Expanded(
                child: AutoSizeText(
                  ingredient.nom,
                  maxLines: 3, // 🔥 plus de lignes
                  minFontSize: 8, // 🔥 taille minimale
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 4),

              // 🔹 Quantité (1 ligne max)
              Text(
                ingredient.quantite,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  color:
                      isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/utils/time.dart';

class QuickRecipesPage extends StatelessWidget {
  const QuickRecipesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    // 🔹 Récupérer les recettes
    final List<Recette> toutesRecettes = Get.arguments as List<Recette>;

    // 🔹 Filtrer les recettes rapides
    final List<Recette> quickRecipes = toutesRecettes
        .where((r) {
          final total = extractMinutes(r.tempsPreparation) +
              extractMinutes(r.tempsCuisson);
          return total <= 30;
        })
        .toList()
      ..sort((a, b) {
        final totalA = extractMinutes(a.tempsPreparation) +
            extractMinutes(a.tempsCuisson);
        final totalB = extractMinutes(b.tempsPreparation) +
            extractMinutes(b.tempsCuisson);
        return totalA.compareTo(totalB);
      });

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      appBar: _buildAppBar(context, isDarkMode, quickRecipes.length),
      body: quickRecipes.isEmpty
          ? _buildEmptyState(context, isDarkMode)
          : _buildRecipeGrid(quickRecipes, isDarkMode),
    );
  }

  // ============================================================
  // APP BAR ADAPTATIF
  // ============================================================
  PreferredSizeWidget _buildAppBar(
    BuildContext context,
    bool isDarkMode,
    int count,
  ) {
    // 🔹 Détection de la taille de l'écran
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallScreen = screenWidth < 380;

    return AppBar(
      elevation: 0,
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_rounded,
          color: isDarkMode ? Colors.white : Colors.black87,
        ),
        onPressed: () => Navigator.of(context).pop(),
      ),
      title: Row(
        children: [
          // 🔹 Icône cachée sur très petits écrans
          if (!isSmallScreen)
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.flash_on_rounded,
                color: primaryColor,
                size: 18,
              ),
            ),
          if (!isSmallScreen) const SizedBox(width: 10),

          // 🔹 Titre adaptatif avec Expanded
          Expanded(
            child: Text(
              isSmallScreen ? "Rapides ⚡" : "Recettes rapides ⚡",
              style: TextStyle(
                fontSize: isSmallScreen ? 16 : 20,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : primaryColor,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
      centerTitle: false,
      actions: [
        Padding(
          padding: EdgeInsets.only(right: isSmallScreen ? 8 : 16),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: isSmallScreen ? 6 : 10,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Text(
                isSmallScreen ? "$count" : "$count recettes",
                style: TextStyle(
                  fontSize: isSmallScreen ? 10 : 12,
                  color: primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // GRILLE DES RECETTES
  // ============================================================
  Widget _buildRecipeGrid(List<Recette> recipes, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: GridView.builder(
        itemCount: recipes.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemBuilder: (context, index) {
          final recette = recipes[index];
          final totalTime = extractMinutes(recette.tempsPreparation) +
              extractMinutes(recette.tempsCuisson);

          return _RecipeCard(
            recette: recette,
            totalTime: totalTime,
            isDarkMode: isDarkMode,
            onTap: () {
              Get.toNamed("/recipepage", arguments: recette);
            },
          );
        },
      ),
    );
  }

  // ============================================================
  // ÉTAT VIDE
  // ============================================================
  Widget _buildEmptyState(BuildContext context, bool isDarkMode) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.timer_off_rounded,
              size: 80,
              color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              "Aucune recette rapide",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Aucune recette ne correspond à vos critères de rapidité pour le moment.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text("Retourner à l'accueil"),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// WIDGET CARTE RECETTE
// ============================================================
class _RecipeCard extends StatelessWidget {
  final Recette recette;
  final int totalTime;
  final bool isDarkMode;
  final VoidCallback onTap;

  const _RecipeCard({
    required this.recette,
    required this.totalTime,
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 🔹 Image
              Image.asset(
                recette.image,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: isDarkMode ? Colors.grey.shade700 : Colors.grey.shade300,
                  child: const Icon(
                    Icons.image_not_supported,
                    size: 40,
                    color: Colors.grey,
                  ),
                ),
              ),
              // 🔹 Overlay sombre
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.7),
                      Colors.black.withOpacity(0.2),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
              // 🔹 Badge "Rapide"
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.green.shade500,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.flash_on_rounded,
                        color: Colors.white,
                        size: 12,
                      ),
                      SizedBox(width: 2),
                      Text(
                        "Rapide",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // 🔹 Contenu en bas
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      recette.titre,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        height: 1.2,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "$totalTime min",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                        const Spacer(),
                        // 🔹 Catégorie adaptative
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              recette.categorie,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 9,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
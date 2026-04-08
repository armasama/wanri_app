import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';

class AllRecipesPage extends StatelessWidget {
  const AllRecipesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Recette> recettes = Get.arguments ?? [];
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          "Toutes les recettes",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: isDarkMode ? Colors.white : primaryColor,
          ),
        ),
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.black,
        ),
      ),
      body: recettes.isEmpty
          ? _EmptyState(isDarkMode: isDarkMode)
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
              itemCount: recettes.length,
              itemBuilder: (context, index) {
                final recette = recettes[index];
                return _RecipeCard(
                  recette: recette,
                  isDarkMode: isDarkMode,
                  onTap: () {
                    Get.toNamed(
                      "/recipepage",
                      arguments: recette,
                    );
                  },
                );
              },
            ),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  final Recette recette;
  final bool isDarkMode;
  final VoidCallback onTap;

  const _RecipeCard({
    required this.recette,
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: isDarkMode
              ? const Color(0xFF1E1E1E)
              : const Color(0xFFF6F6F6),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            /// 🖼 IMAGE
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(18),
              ),
              child: Image.asset(
                recette.image,
                width: 110,
                height: 110,
                fit: BoxFit.cover,
              ),
            ),

            /// 📄 INFOS
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recette.titre,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.restaurant_menu,
                          size: 16,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            recette.categorie,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              color: isDarkMode
                                  ? Colors.grey.shade400
                                  : Colors.grey.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            /// ➡️ CHEVRON
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Icon(
                Icons.chevron_right_rounded,
                size: 28,
                color:
                    isDarkMode ? Colors.grey.shade600 : Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final bool isDarkMode;

  const _EmptyState({required this.isDarkMode});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.no_food_outlined,
            size: 64,
            color: isDarkMode
                ? Colors.grey.shade600
                : Colors.grey.shade400,
          ),
          const SizedBox(height: 12),
          Text(
            "Aucune recette disponible",
            style: TextStyle(
              fontSize: 16,
              color: isDarkMode
                  ? Colors.grey.shade400
                  : Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}

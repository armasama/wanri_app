// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wanriteyo/models/recipeModel.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/screens/constants.dart';

// class AllRecipesPage extends StatelessWidget {
//   const AllRecipesPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final List<Recette> recettes = Get.arguments ?? [];
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

//     return Scaffold(
//       backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         title: Text(
//           "Toutes les recettes",
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w600,
//             color: isDarkMode ? Colors.white : primaryColor,
//           ),
//         ),
//         iconTheme: IconThemeData(
//           color: isDarkMode ? Colors.white : Colors.black,
//         ),
//       ),
//       body: recettes.isEmpty
//           ? _EmptyState(isDarkMode: isDarkMode)
//           : ListView.builder(
//               padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
//               itemCount: recettes.length,
//               itemBuilder: (context, index) {
//                 final recette = recettes[index];
//                 return _RecipeCard(
//                   recette: recette,
//                   isDarkMode: isDarkMode,
//                   onTap: () {
//                     Get.toNamed(
//                       "/recipepage",
//                       arguments: recette,
//                     );
//                   },
//                 );
//               },
//             ),
//     );
//   }
// }

// class _RecipeCard extends StatelessWidget {
//   final Recette recette;
//   final bool isDarkMode;
//   final VoidCallback onTap;

//   const _RecipeCard({
//     required this.recette,
//     required this.isDarkMode,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 14),
//         decoration: BoxDecoration(
//           color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF6F6F6),
//           borderRadius: BorderRadius.circular(18),
//         ),
//         child: Row(
//           children: [
//             /// 🖼 IMAGE
//             ClipRRect(
//               borderRadius: const BorderRadius.horizontal(
//                 left: Radius.circular(18),
//               ),
//               child: Image.asset(
//                 recette.image,
//                 width: 110,
//                 height: 110,
//                 fit: BoxFit.cover,
//               ),
//             ),

//             /// 📄 INFOS
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       recette.titre,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                         color: isDarkMode ? Colors.white : Colors.black,
//                       ),
//                     ),
//                     const SizedBox(height: 6),
//                     Row(
//                       children: [
//                         const Icon(
//                           Icons.restaurant_menu,
//                           size: 16,
//                           color: Colors.grey,
//                         ),
//                         const SizedBox(width: 6),
//                         Expanded(
//                           child: Text(
//                             recette.categorie,
//                             maxLines: 1,
//                             overflow: TextOverflow.ellipsis,
//                             style: TextStyle(
//                               fontSize: 14,
//                               color: isDarkMode
//                                   ? Colors.grey.shade400
//                                   : Colors.grey.shade700,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             /// ➡️ CHEVRON
//             Padding(
//               padding: const EdgeInsets.only(right: 12),
//               child: Icon(
//                 Icons.chevron_right_rounded,
//                 size: 28,
//                 color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade500,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _EmptyState extends StatelessWidget {
//   final bool isDarkMode;

//   const _EmptyState({required this.isDarkMode});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(
//             Icons.no_food_outlined,
//             size: 64,
//             color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
//           ),
//           const SizedBox(height: 12),
//           Text(
//             "Aucune recette disponible",
//             style: TextStyle(
//               fontSize: 16,
//               color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/utils/time.dart';

class AllRecipesPage extends StatelessWidget {
  const AllRecipesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Recette> recettes = Get.arguments ?? [];
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      appBar: _buildAppBar(isDarkMode, recettes.length),
      body: recettes.isEmpty
          ? const _EmptyState()
          : _buildRecipeList(recettes, isDarkMode),
    );
  }

  // ============================================================
  // APP BAR
  // ============================================================
  PreferredSizeWidget _buildAppBar(bool isDarkMode, int count) {
    return AppBar(
      elevation: 0,
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_rounded,
          color: isDarkMode ? Colors.white : Colors.black87,
        ),
        onPressed: () => Get.back(),
      ),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.restaurant_menu_rounded,
              color: primaryColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "Toutes les recettes",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : primaryColor,
            ),
          ),
        ],
      ),
      centerTitle: false,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              "$count recettes",
              style: TextStyle(
                fontSize: 12,
                color: primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // LISTE DES RECETTES
  // ============================================================
  Widget _buildRecipeList(List<Recette> recettes, bool isDarkMode) {
    return ListView.builder(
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
    );
  }
}

// ============================================================
// CARTE RECETTE
// ============================================================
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
    final totalTime = extractMinutes(recette.tempsPreparation) +
        extractMinutes(recette.tempsCuisson);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: isDarkMode
                  ? Colors.black.withOpacity(0.3)
                  : Colors.grey.withOpacity(0.15),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: isDarkMode
                ? Colors.grey.shade800.withOpacity(0.3)
                : Colors.grey.shade200.withOpacity(0.5),
            width: 1,
          ),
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
                errorBuilder: (_, __, ___) => Container(
                  width: 110,
                  height: 110,
                  color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200,
                  child: const Icon(
                    Icons.image_not_supported,
                    size: 30,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),

            /// 📄 INFOS
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 Titre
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

                    // 🔹 Catégorie
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: primaryColor.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            recette.categorie,
                            style: TextStyle(
                              fontSize: 11,
                              color: primaryColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // 🔹 Temps
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "$totalTime min",
                          style: TextStyle(
                            fontSize: 13,
                            color: isDarkMode
                                ? Colors.grey.shade400
                                : Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.restaurant_rounded,
                          size: 14,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "${recette.ingredients.length} ingrédients",
                          style: TextStyle(
                            fontSize: 13,
                            color: isDarkMode
                                ? Colors.grey.shade400
                                : Colors.grey.shade600,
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
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.chevron_right_rounded,
                  size: 22,
                  color: primaryColor,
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
// ÉTAT VIDE
// ============================================================
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: isDarkMode
                    ? Colors.grey.shade800.withOpacity(0.3)
                    : Colors.grey.shade200.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.no_food_outlined,
                size: 64,
                color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              "Aucune recette disponible",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Les recettes apparaîtront ici dès qu'elles seront ajoutées.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => Get.back(),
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
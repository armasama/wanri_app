// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:lottie/lottie.dart';
// import 'package:provider/provider.dart';
// import 'package:wanriteyo/controllers/HomeController.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/models/recipeModel.dart';

// class FavoritePage extends StatelessWidget {
//   FavoritePage({super.key});

//   final HomeController controller = Get.find<HomeController>();

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = context.watch<ThemeProvider>();
//     final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

//     return Scaffold(
//       backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
//       body: Obx(() {
//         if (controller.myFavorites.isEmpty) {
//           return const _EmptyFavoritesState();
//         }
//         if (!controller.favoritesLoaded.value) {
//           return const Center(child: CircularProgressIndicator());
//         }

//         return GridView.builder(
//           padding: const EdgeInsets.fromLTRB(
//             10,
//             80,
//             10,
//             100,
//           ),
//           itemCount: controller.myFavorites.length,
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2,
//             crossAxisSpacing: 14,
//             mainAxisSpacing: 14,
//             childAspectRatio: 0.72,
//           ),
//           itemBuilder: (context, index) {
//             final recette = controller.myFavorites[index];

//             return _FavoriteCard(
//               recette: recette,
//               onTap: () {
//                 Get.toNamed(
//                   "/recipepage",
//                   arguments: recette,
//                 );
//               },
//             );
//           },
//         );
//       }),
//     );
//   }
// }

// class _FavoriteCard extends StatelessWidget {
//   final Recette recette;
//   final VoidCallback onTap;

//   const _FavoriteCard({
//     required this.recette,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(18),
//         child: Stack(
//           fit: StackFit.expand,
//           children: [
//             Image.asset(
//               recette.image,
//               fit: BoxFit.cover,
//               errorBuilder: (_, __, ___) => Container(
//                 color: Colors.grey.shade300,
//                 child: const Icon(Icons.image_not_supported),
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.black.withOpacity(0.65),
//                     Colors.black.withOpacity(0.15),
//                   ],
//                   begin: Alignment.bottomCenter,
//                   end: Alignment.topCenter,
//                 ),
//               ),
//             ),
//             Align(
//               alignment: Alignment.bottomLeft,
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Text(
//                   recette.titre,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     height: 1.25,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _EmptyFavoritesState extends StatelessWidget {
//   const _EmptyFavoritesState();

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 32),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Lottie.asset(
//               'assets/json/add.json',
//               height: 180,
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               "Aucun favori pour le moment",
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             const SizedBox(height: 8),
//             const Text(
//               "Ajoutez des recettes à vos favoris pour les retrouver rapidement ici.",
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: Colors.grey,
//                 height: 1.4,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/screens/constants.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      body: Obx(() {
        // 🔹 État de chargement
        if (!controller.favoritesLoaded.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: primaryColor,
            ),
          );
        }

        // 🔹 Liste vide
        if (controller.myFavorites.isEmpty) {
          return const _EmptyFavoritesState();
        }

        // 🔹 Liste des favoris
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(12, 80, 12, 100),
          itemCount: controller.myFavorites.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final recette = controller.myFavorites[index];

            return _FavoriteCard(
              recette: recette,
              onTap: () {
                // 🔹 Navigation avec arguments
                Get.toNamed(
                  '/recipepage',
                  arguments: recette,
                );
              },
              onRemove: () {
                controller.toggleFavorite(recette);
                Get.snackbar(
                  'Retiré des favoris',
                  '${recette.titre} a été retiré',
                  snackPosition: SnackPosition.BOTTOM,
                  duration: const Duration(seconds: 2),
                  backgroundColor: Colors.red.shade100,
                  colorText: Colors.red.shade900,
                );
              },
            );
          },
        );
      }),
    );
  }
}

/// 🔹 CARTE FAVORI AVEC BOUTON SUPPRIMER
class _FavoriteCard extends StatelessWidget {
  final Recette recette;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const _FavoriteCard({
    required this.recette,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // 🔹 Image
            Image.asset(
              recette.image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey.shade300,
                child: const Icon(
                  Icons.image_not_supported,
                  size: 40,
                  color: Colors.grey,
                ),
              ),
            ),

            // 🔹 Gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.7),
                    Colors.black.withOpacity(0.1),
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),

            // 🔹 Titre en bas
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  recette.titre,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    height: 1.25,
                  ),
                ),
              ),
            ),

            // 🔹 Bouton supprimer (en haut à droite)
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: onRemove,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 ÉTAT VIDE AVEC ANIMATION
class _EmptyFavoritesState extends StatelessWidget {
  const _EmptyFavoritesState();

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              'assets/json/add.json',
              height: 180,
            ),
            const SizedBox(height: 24),
            Text(
              "Aucun favori pour le moment",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Ajoutez des recettes à vos favoris en cliquant sur le cœur ❤️\npour les retrouver rapidement ici.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                fontSize: 14,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
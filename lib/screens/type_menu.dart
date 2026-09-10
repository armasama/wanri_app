// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/models/recipeModel.dart';
// import 'package:wanriteyo/services/recette_service.dart';
// import 'package:wanriteyo/screens/constants.dart';

// class RecettesParCategorie extends StatelessWidget {
//   RecettesParCategorie({super.key});

//   final RecetteService _service = RecetteService();

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = context.watch<ThemeProvider>();
//     final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

//     final args = Get.arguments as Map<String, dynamic>;
//     final String type = args["type"];
//     final String value = args["value"];

//     return Scaffold(
//       backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         iconTheme: IconThemeData(
//           color: isDarkMode ? Colors.white : Colors.black,
//         ),
//         title: Text(
//           type == "categorie"
//               ? "Recettes ${value.tr}"
//               : "Résultats pour ${value.tr}",
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.w600,
//             color: isDarkMode ? Colors.white : primaryColor,
//           ),
//         ),
//       ),
//       body: FutureBuilder<List<Recette>>(
//         future: _service.chargerRecettes(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const _LoadingState();
//           }

//           if (snapshot.hasError) {
//             return _ErrorState(message: snapshot.error.toString());
//           }

//           final recettes = snapshot.data ?? [];

//           List<Recette> recettesFiltrees = type == "categorie"
//               ? _service.filtrerParCategorie(recettes, value)
//               : _service.rechercheGlobale(recettes, value);

//           if (recettesFiltrees.isEmpty) {
//             return _EmptyState(value: value);
//           }

//           return GridView.builder(
//             padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
//             itemCount: recettesFiltrees.length,
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               crossAxisSpacing: 14,
//               mainAxisSpacing: 14,
//               childAspectRatio: 0.75,
//             ),
//             itemBuilder: (context, index) {
//               return _RecipeCard(
//                 recette: recettesFiltrees[index],
//                 isDarkMode: isDarkMode,
//                 onTap: () {
//                   Get.toNamed(
//                     "/recipepage",
//                     arguments: recettesFiltrees[index],
//                   );
//                 },
//               );
//             },
//           );
//         },
//       ),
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
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(18),
//         child: Stack(
//           fit: StackFit.expand,
//           children: [
//             Image.asset(
//               recette.image,
//               fit: BoxFit.cover,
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
//               alignment: Alignment.bottomCenter,
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Text(
//                   recette.titre,
//                   textAlign: TextAlign.center,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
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

// class _LoadingState extends StatelessWidget {
//   const _LoadingState();

//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: CircularProgressIndicator(color: primaryColor),
//     );
//   }
// }

// class _ErrorState extends StatelessWidget {
//   final String message;

//   const _ErrorState({required this.message});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Text(
//           "Une erreur est survenue\n$message",
//           textAlign: TextAlign.center,
//           style: const TextStyle(color: Colors.red),
//         ),
//       ),
//     );
//   }
// }

// class _EmptyState extends StatelessWidget {
//   final String value;

//   const _EmptyState({required this.value});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           const Icon(
//             Icons.restaurant_menu_outlined,
//             size: 64,
//             color: Colors.grey,
//           ),
//           const SizedBox(height: 12),
//           Text(
//             "Aucune recette trouvée pour \"$value\"",
//             textAlign: TextAlign.center,
//             style: const TextStyle(color: Colors.grey),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/services/recette_service.dart';
import 'package:wanriteyo/screens/constants.dart';

class RecettesParCategorie extends StatefulWidget {
  const RecettesParCategorie({super.key});

  @override
  State<RecettesParCategorie> createState() => _RecettesParCategorieState();
}

class _RecettesParCategorieState extends State<RecettesParCategorie>
    with AutomaticKeepAliveClientMixin {
  final RecetteService _service = RecetteService();
  late Future<List<Recette>> _futureRecettes;
  bool _isLoading = true;

  // 🔹 Garder l'état en mémoire
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _futureRecettes = _service.chargerRecettes();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final themeProvider = context.watch<ThemeProvider>();
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    final args = Get.arguments as Map<String, dynamic>;
    final String type = args["type"] ?? "categorie";
    final String value = args["value"] ?? "";

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      appBar: _buildAppBar(isDarkMode, type, value),
      body: FutureBuilder<List<Recette>>(
        future: _futureRecettes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const _LoadingState();
          }

          if (snapshot.hasError) {
            return _ErrorState(
              message: snapshot.error.toString(),
              onRetry: () {
                setState(() {
                  _futureRecettes = _service.chargerRecettes();
                });
              },
            );
          }

          final recettes = snapshot.data ?? [];
          final recettesFiltrees = _filtrerRecettes(recettes, type, value);

          if (recettesFiltrees.isEmpty) {
            return _EmptyState(
              type: type,
              value: value,
              isDarkMode: isDarkMode,
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            itemCount: recettesFiltrees.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              return _RecipeCard(
                recette: recettesFiltrees[index],
                isDarkMode: isDarkMode,
                onTap: () {
                  Get.toNamed(
                    "/recipepage",
                    arguments: recettesFiltrees[index],
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  // ================= APP BAR =================
  PreferredSizeWidget _buildAppBar(bool isDarkMode, String type, String value) {
    // 🔹 Déterminer le titre
    String title;
    IconData icon;

    if (type == "categorie") {
      title = value;
      icon = Icons.category_rounded;
    } else if (type == "ingredient") {
      title = "Recettes avec $value";
      icon = Icons.search_rounded;
    } else {
      title = "Résultats pour $value";
      icon = Icons.search_rounded;
    }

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
            child: Icon(
              icon,
              color: primaryColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : primaryColor,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      centerTitle: false,
    );
  }

  // ================= FILTRAGE =================
  List<Recette> _filtrerRecettes(
    List<Recette> recettes,
    String type,
    String value,
  ) {
    if (type == "categorie") {
      return _service.filtrerParCategorie(recettes, value);
    } else if (type == "ingredient") {
      return _service.filtrerParIngredient(recettes, value);
    } else {
      return _service.rechercheGlobale(recettes, value);
    }
  }
}

// ================= WIDGETS =================

/// 🔹 CARTE RECETTE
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
    final controller = Get.find<HomeController>();
    final isFavorite = controller.isFavorite(recette);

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
                color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200,
                child: const Icon(
                  Icons.image_not_supported,
                  color: Colors.grey,
                  size: 40,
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
            // 🔹 Titre
            Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 Catégorie (badge)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: primaryColor.withOpacity(0.8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        recette.categorie,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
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
                  ],
                ),
              ),
            ),
            // 🔹 Cœur favori
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () {
                  controller.toggleFavorite(recette);
                  Get.snackbar(
                    isFavorite ? 'Retiré des favoris' : 'Ajouté aux favoris',
                    recette.titre,
                    snackPosition: SnackPosition.BOTTOM,
                    duration: const Duration(seconds: 2),
                    backgroundColor: isFavorite ? Colors.red.shade100 : Colors.green.shade100,
                    colorText: isFavorite ? Colors.red.shade900 : Colors.green.shade900,
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: isFavorite ? Colors.red.shade400 : Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ),
            // 🔹 Temps de cuisson (en bas à droite)
            Positioned(
              bottom: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      color: Colors.white,
                      size: 12,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      recette.tempsPreparation,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 🔹 ÉTAT DE CHARGEMENT
class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            color: primaryColor,
            strokeWidth: 3,
          ),
          SizedBox(height: 16),
          Text(
            "Chargement des recettes...",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

/// 🔹 ÉTAT D'ERREUR
class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              "Une erreur est survenue",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text("Réessayer"),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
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

/// 🔹 ÉTAT VIDE
class _EmptyState extends StatelessWidget {
  final String type;
  final String value;
  final bool isDarkMode;

  const _EmptyState({
    required this.type,
    required this.value,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    String message;
    String subMessage;

    if (type == "categorie") {
      message = "Aucune recette dans la catégorie";
      subMessage = "\"$value\" pour le moment";
    } else {
      message = "Aucune recette trouvée pour";
      subMessage = "\"$value\"";
    }

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 80,
              color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subMessage,
              style: TextStyle(
                fontSize: 16,
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.arrow_back_rounded),
              label: const Text("Retourner à l'accueil"),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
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
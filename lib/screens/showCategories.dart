// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/models/recipeModel.dart';
// import 'package:wanriteyo/services/recette_service.dart';
// import 'package:wanriteyo/screens/constants.dart';

// class AllCategories extends StatelessWidget {
//   AllCategories({super.key});

//   final RecetteService _service = RecetteService();

//   final Map<String, String> categoryImages = {
//     'Plat principal': 'assets/image/prin.jpg',
//     'Accompagnement': 'assets/image/abloo.png',
//     'Sauce': 'assets/image/sau.jpg',
//     'Dessert': 'assets/image/des.jpg',
//     'Entrée': 'assets/image/entree.jpg',
//     'Snacks': 'assets/image/tale.png',
//     'Boissons': 'assets/image/entree.jpg',
//   };

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

//     return Scaffold(
//       backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         iconTheme: IconThemeData(
//           color: isDarkMode ? Colors.white : Colors.black,
//         ),
//         title: Text(
//           "Catégories",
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
//             return _ErrorState(
//               message: snapshot.error.toString(),
//             );
//           }

//           final recettes = snapshot.data ?? [];

//           final categories = recettes.map((r) => r.categorie).toSet().toList();

//           if (categories.isEmpty) {
//             return const _EmptyState();
//           }

//           return GridView.builder(
//             padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
//             itemCount: categories.length,
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 2,
//               crossAxisSpacing: 14,
//               mainAxisSpacing: 14,
//               childAspectRatio: 1,
//             ),
//             itemBuilder: (context, index) {
//               final category = categories[index];
//               final image =
//                   categoryImages[category] ?? 'assets/image/default.jpg';

//               return _CategoryCard(
//                 category: category,
//                 image: image,
//                 isDarkMode: isDarkMode,
//                 onTap: () {
//                   Get.toNamed(
//                     '/searchCategory',
//                     arguments: {
//                       "type": "categorie",
//                       "value": category,
//                     },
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

// class _CategoryCard extends StatelessWidget {
//   final String category;
//   final String image;
//   final bool isDarkMode;
//   final VoidCallback onTap;

//   const _CategoryCard({
//     required this.category,
//     required this.image,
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
//               image,
//               fit: BoxFit.cover,
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.black.withOpacity(0.65),
//                     Colors.black.withOpacity(0.25),
//                   ],
//                   begin: Alignment.bottomCenter,
//                   end: Alignment.topCenter,
//                 ),
//               ),
//             ),
//             Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Text(
//                   category.tr,
//                   textAlign: TextAlign.center,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.white,
//                     height: 1.2,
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
//       child: CircularProgressIndicator(),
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
//   const _EmptyState();

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: const [
//           Icon(
//             Icons.category_outlined,
//             size: 64,
//             color: Colors.grey,
//           ),
//           SizedBox(height: 12),
//           Text(
//             "Aucune catégorie disponible",
//             style: TextStyle(color: Colors.grey),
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

class AllCategories extends StatefulWidget {
  const AllCategories({super.key});

  @override
  State<AllCategories> createState() => _AllCategoriesState();
}

class _AllCategoriesState extends State<AllCategories>
    with AutomaticKeepAliveClientMixin {
  final RecetteService _service = RecetteService();
  late Future<List<Recette>> _futureRecettes;

  // 🔹 Garder l'état en mémoire
  @override
  bool get wantKeepAlive => true;

  // 🔹 Images des catégories
  final Map<String, String> _categoryImages = {
    'Plat principal': 'assets/image/prin.jpg',
    'Accompagnement': 'assets/image/abloo.png',
    'Sauce': 'assets/image/sau.jpg',
    'Dessert': 'assets/image/des.jpg',
    'Entrée': 'assets/image/entree.jpg',
    'Snacks': 'assets/image/tale.png',
    'Boisson': 'assets/image/entree.jpg',
  };

  // 🔹 Icônes des catégories
  final Map<String, IconData> _categoryIcons = {
    'Plat principal': Icons.restaurant_rounded,
    'Accompagnement': Icons.food_bank_rounded,
    'Sauce': Icons.opacity_rounded,
    'Dessert': Icons.cake_rounded,
    'Entrée': Icons.lunch_dining_rounded,
    'Snacks': Icons.cookie_rounded,
    'Boisson': Icons.local_drink_rounded,
  };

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

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      appBar: _buildAppBar(isDarkMode),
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
          final categories = _getCategoriesWithCount(recettes);

          if (categories.isEmpty) {
            return const _EmptyState();
          }

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              final category = categories[index];
              final image = _categoryImages[category.name] ??
                  'assets/image/default.jpg';
              final icon = _categoryIcons[category.name] ?? Icons.category;

              return _CategoryCard(
                category: category.name,
                image: image,
                icon: icon,
                count: category.count,
                isDarkMode: isDarkMode,
                onTap: () {
                  final controller = Get.find<HomeController>();
                  controller.searchFocusNode.unfocus();
                  Get.toNamed(
                    '/searchCategory',
                    arguments: {
                      "type": "categorie",
                      "value": category.name,
                    },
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
  PreferredSizeWidget _buildAppBar(bool isDarkMode) {
    return AppBar(
      elevation: 0,
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_rounded,
          color: isDarkMode ? Colors.white : Colors.black87,
        ),
onPressed: () {
   Navigator.of(context).pop();
},
       // onPressed: () => Get.back(),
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
              Icons.category_rounded,
              color: primaryColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "Catégories",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : primaryColor,
            ),
          ),
        ],
      ),
      centerTitle: false,
    );
  }

  // ================= UTILITAIRES =================
  List<_CategoryWithCount> _getCategoriesWithCount(List<Recette> recettes) {
    final Map<String, int> countMap = {};
    for (final recette in recettes) {
      countMap[recette.categorie] = (countMap[recette.categorie] ?? 0) + 1;
    }

    final List<_CategoryWithCount> result = [];
    countMap.forEach((name, count) {
      result.add(_CategoryWithCount(name: name, count: count));
    });

    // 🔹 Trier par nombre de recettes (décroissant)
    result.sort((a, b) => b.count.compareTo(a.count));

    return result;
  }
}

// ============================================================
// MODÈLE CATÉGORIE AVEC COMPTEUR
// ============================================================
class _CategoryWithCount {
  final String name;
  final int count;

  _CategoryWithCount({required this.name, required this.count});
}

// ============================================================
// CARTE CATÉGORIE
// ============================================================
class _CategoryCard extends StatelessWidget {
  final String category;
  final String image;
  final IconData icon;
  final int count;
  final bool isDarkMode;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.image,
    required this.icon,
    required this.count,
    required this.isDarkMode,
    required this.onTap,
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
            // 🔹 Image avec errorBuilder
            Image.asset(
              image,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200,
                child: Icon(
                  icon,
                  size: 50,
                  color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
                ),
              ),
            ),
            // 🔹 Overlay gradient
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
            // 🔹 Contenu
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // 🔹 Icône décorative
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      icon,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // 🔹 Nom de la catégorie
                  Text(
                    category,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  // 🔹 Nombre de recettes
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "$count recette${count > 1 ? 's' : ''}",
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// ÉTAT DE CHARGEMENT
// ============================================================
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
            "Chargement des catégories...",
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

// ============================================================
// ÉTAT D'ERREUR AVEC RETRY
// ============================================================
class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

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
                color: isDarkMode ? Colors.white : Colors.grey.shade800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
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

// ============================================================
// ÉTAT VIDE
// ============================================================
class _EmptyState extends StatelessWidget {
  const _EmptyState();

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
            Icon(
              Icons.category_outlined,
              size: 80,
              color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              "Aucune catégorie disponible",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Ajoutez des recettes pour voir apparaître les catégories",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
   Navigator.of(context).pop();
},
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
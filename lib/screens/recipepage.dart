// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/models/recipeModel.dart';
// import 'package:wanriteyo/controllers/HomeController.dart';
// import 'package:wanriteyo/screens/constants.dart';
// import 'package:wanriteyo/widgets/ingredients_widget.dart';

// class RecipePage extends StatelessWidget {
//   final HomeController _homeController = Get.find();

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
//     final Recette recette = Get.arguments as Recette;

//     return Scaffold(
//       backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
//       body: SafeArea(
//         child: CustomScrollView(
//           slivers: [
//             /// 🔥 HERO IMAGE
//             SliverAppBar(
//               pinned: true,
//               expandedHeight: 280,
//               backgroundColor: Colors.transparent,
//               iconTheme: IconThemeData(
//                 color: isDarkMode ? Colors.white : Colors.white,
//               ),
//               flexibleSpace: FlexibleSpaceBar(
//                 title: Text(
//                   recette.titre.tr,
//                   style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.w600,
//                       color: isDarkMode ? Colors.white : primaryColor),
//                 ),
//                 background: Stack(
//                   fit: StackFit.expand,
//                   children: [
//                     Image.asset(
//                       recette.image,
//                       fit: BoxFit.cover,
//                     ),
//                     Container(
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.bottomCenter,
//                           end: Alignment.topCenter,
//                           colors: [
//                             Colors.black.withOpacity(0.65),
//                             Colors.transparent,
//                           ],
//                         ),
//                       ),
//                     ),
//                     Positioned(
//                       top: 20,
//                       right: 16,
//                       child: Obx(() {
//                         final isFavorite = _homeController.isFavorite(recette);

//                         return Container(
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             shape: BoxShape.circle,
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.15),
//                                 blurRadius: 6,
//                                 offset: Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: IconButton(
//                             icon: Icon(
//                               isFavorite
//                                   ? Icons.favorite
//                                   : Icons.favorite_border,
//                               color: isFavorite ? secondaryColor : Colors.black,
//                             ),
//                             iconSize: 26,
//                             onPressed: () {
//                               _homeController.toggleFavorite(recette);
//                             },
//                           ),
//                         );
//                       }),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             /// 📄 CONTENT
//             SliverPadding(
//               padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
//               sliver: SliverList(
//                 delegate: SliverChildListDelegate(
//                   [
//                     /// ℹ️ INFO CARDS
//                     SizedBox(
//                       height: 100,
//                       child: ListView(
//                         scrollDirection: Axis.horizontal,
//                         children: [
//                           _infoTile(
//                             icon: Icons.timer,
//                             label: "Préparation",
//                             value: recette.tempsPreparation,
//                             isDarkMode: isDarkMode,
//                           ),
//                           _infoTile(
//                             icon: Icons.local_fire_department,
//                             label: "Cuisson",
//                             value: recette.tempsCuisson,
//                             isDarkMode: isDarkMode,
//                           ),
//                           _infoTile(
//                             icon: Icons.restaurant,
//                             label: "Catégorie",
//                             value: recette.categorie,
//                             isDarkMode: isDarkMode,
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 24),

//                     /// 🧺 INGRÉDIENTS
//                     _sectionTitle(
//                       context,
//                       icon: Icons.shopping_basket,
//                       title: "Ingrédients",
//                       isDarkMode: isDarkMode,
//                     ),

//                     const SizedBox(height: 12),

//                     ingredientsGridView(
//                       isDarkMode: isDarkMode,
//                       ingredients: recette.ingredients,
//                     ),

//                     const SizedBox(height: 30),

//                     /// 📝 ÉTAPES
//                     _sectionTitle(
//                       context,
//                       icon: Icons.format_list_numbered,
//                       title: "Étapes de préparation",
//                       isDarkMode: isDarkMode,
//                     ),

//                     const SizedBox(height: 12),

//                     ...recette.etapes.asMap().entries.map((entry) {
//                       final index = entry.key;
//                       final etape = entry.value;

//                       return Container(
//                         margin: const EdgeInsets.only(bottom: 12),
//                         padding: const EdgeInsets.all(14),
//                         decoration: BoxDecoration(
//                           color: isDarkMode
//                               ? const Color(0xFF1E1E1E)
//                               : const Color(0xFFF6F6F6),
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Container(
//                               width: 34,
//                               height: 34,
//                               decoration: BoxDecoration(
//                                 color: secondaryColor,
//                                 shape: BoxShape.circle,
//                               ),
//                               child: Center(
//                                 child: Text(
//                                   "${index + 1}",
//                                   style: const TextStyle(
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 14),
//                             Expanded(
//                               child: Text(
//                                 etape,
//                                 softWrap: true,
//                                 style: TextStyle(
//                                   fontSize: 15.5,
//                                   height: 1.6,
//                                   color:
//                                       isDarkMode ? Colors.white : Colors.black,
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔹 SECTION TITLE
//   Widget _sectionTitle(
//     BuildContext context, {
//     required IconData icon,
//     required String title,
//     required bool isDarkMode,
//   }) {
//     return Row(
//       children: [
//         Icon(icon, color: primaryColor),
//         const SizedBox(width: 8),
//         Text(
//           title,
//           style: Theme.of(context).textTheme.titleLarge!.copyWith(
//                 fontWeight: FontWeight.w600,
//                 color: isDarkMode ? Colors.white : Colors.black,
//               ),
//         ),
//       ],
//     );
//   }

//   /// 🔹 INFO TILE
//   Widget _infoTile({
//     required IconData icon,
//     required String label,
//     required String value,
//     required bool isDarkMode,
//   }) {
//     return Container(
//       width: 100,
//       margin: const EdgeInsets.only(right: 12),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF5F5F5),
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, color: primaryColor),
//           const SizedBox(height: 8),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 13,
//               color: Colors.grey.shade600,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             value,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w600,
//               color: isDarkMode ? Colors.white : Colors.black,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:share_plus/share_plus.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/models/recipeModel.dart';
// import 'package:wanriteyo/controllers/HomeController.dart';
// import 'package:wanriteyo/screens/constants.dart';
// import 'package:wanriteyo/widgets/ingredients_widget.dart';

// class RecipePage extends StatelessWidget {
//   const RecipePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
//     final HomeController homeController = Get.find<HomeController>();
//     final Recette recette = Get.arguments as Recette;

//     return Scaffold(
//       backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
//       body: CustomScrollView(
//         slivers: [
//           // ============================================================
//           // 🔥 HERO IMAGE
//           // ============================================================
//           SliverAppBar(
//             pinned: true,
//             expandedHeight: 300,
//             backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
//             elevation: 0,
//             leading: Container(
//               margin: const EdgeInsets.all(8),
//               decoration: BoxDecoration(
//                 color: Colors.black.withOpacity(0.4),
//                 shape: BoxShape.circle,
//               ),
//               child: IconButton(
//                 icon: const Icon(
//                   Icons.arrow_back_rounded,
//                   color: Colors.white,
//                   size: 24,
//                 ),
//                 onPressed: () {
//                    Navigator.of(context).pop();
//                 },
//               ),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               title: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: Colors.black.withOpacity(0.4),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Text(
//                   recette.titre, // 🔹 Supprimé .tr
//                   style: const TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.white,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//               centerTitle: true,
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   // 🔹 Image
//                   Image.asset(
//                     recette.image,
//                     fit: BoxFit.cover,
//                     errorBuilder: (_, __, ___) => Container(
//                       color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200,
//                       child: const Icon(
//                         Icons.image_not_supported,
//                         size: 60,
//                         color: Colors.grey,
//                       ),
//                     ),
//                   ),
//                   // 🔹 Gradient
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.bottomCenter,
//                         end: Alignment.topCenter,
//                         colors: [
//                           Colors.black.withOpacity(0.7),
//                           Colors.black.withOpacity(0.1),
//                         ],
//                       ),
//                     ),
//                   ),
//                   // 🔹 Bouton favori
//                   Positioned(
//                     top: 50,
//                     right: 16,
//                     child: Obx(() {
//                       final isFavorite = homeController.isFavorite(recette);

//                       return Container(
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           shape: BoxShape.circle,
//                           boxShadow: [
//                             BoxShadow(
//                               color: Colors.black.withOpacity(0.2),
//                               blurRadius: 8,
//                               offset: const Offset(0, 3),
//                             ),
//                           ],
//                         ),
//                         child: IconButton(
//                           icon: Icon(
//                             isFavorite
//                                 ? Icons.favorite_rounded
//                                 : Icons.favorite_border_rounded,
//                             color: isFavorite ? Colors.red.shade400 : Colors.black87,
//                           ),
//                           iconSize: 28,
//                           onPressed: () {
//                             homeController.toggleFavorite(recette);
//                             Get.snackbar(
//                               isFavorite ? 'Retiré des favoris' : 'Ajouté aux favoris',
//                               recette.titre,
//                               snackPosition: SnackPosition.BOTTOM,
//                               duration: const Duration(seconds: 2),
//                               backgroundColor: isFavorite
//                                   ? Colors.red.shade100
//                                   : Colors.green.shade100,
//                               colorText: isFavorite
//                                   ? Colors.red.shade900
//                                   : Colors.green.shade900,
//                             );
//                           },
//                         ),
//                       );
//                     }),
//                   ),
//                   // 🔹 Bouton partager
//                   Positioned(
//                     top: 110,  // juste en dessous du favori
//   right: 16,
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         shape: BoxShape.circle,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.2),
//                             blurRadius: 8,
//                             offset: const Offset(0, 3),
//                           ),
//                         ],
//                       ),
//                       child: IconButton(
//                         icon: const Icon(
//                           Icons.share_rounded,
//                           color: Colors.black87,
//                           size: 24,
//                         ),
//                         onPressed: () => _shareRecipe(context, recette),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),

//           // ============================================================
//           // 📄 CONTENU
//           // ============================================================
//           SliverPadding(
//             padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
//             sliver: SliverList(
//               delegate: SliverChildListDelegate(
//                 [
//                   // 🔹 TITRE DE LA RECETTE
//                   Text(
//                     recette.titre,
//                     style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: isDarkMode ? Colors.white : primaryColor,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     recette.categorie,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
//                     ),
//                   ),
//                   const SizedBox(height: 16),

//                   // 🔹 INFO TILES
//                   _buildInfoTiles(recette, isDarkMode),

//                   const SizedBox(height: 24),

//                   // 🔹 INGRÉDIENTS
//                   _buildSectionTitle(
//                     context,
//                     icon: Icons.shopping_basket_rounded,
//                     title: "Ingrédients",
//                     isDarkMode: isDarkMode,
//                   ),
//                   const SizedBox(height: 12),

//                   IngredientsWidget(
//                     isDarkMode: isDarkMode,
//                     ingredients: recette.ingredients,
//                   ),

//                   const SizedBox(height: 30),

//                   // 🔹 ÉTAPES
//                   _buildSectionTitle(
//                     context,
//                     icon: Icons.format_list_numbered_rounded,
//                     title: "Étapes de préparation",
//                     isDarkMode: isDarkMode,
//                   ),
//                   const SizedBox(height: 12),

//                   ...recette.etapes.asMap().entries.map((entry) {
//                     final index = entry.key;
//                     final etape = entry.value;

//                     return _buildStepCard(
//                       index: index,
//                       etape: etape,
//                       isDarkMode: isDarkMode,
//                     );
//                   }),

//                   const SizedBox(height: 40),

//                   // 🔹 BON APPÉTIT
//                   Center(
//                     child: Column(
//                       children: [
//                         const Icon(
//                           Icons.restaurant_rounded,
//                           size: 48,
//                           color: primaryColor,
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           "Bonne dégustation ! 🍽️",
//                           style: TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w600,
//                             color: isDarkMode ? Colors.white : Colors.black87,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           "N'hésitez pas à partager votre création",
//                           style: TextStyle(
//                             fontSize: 14,
//                             color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
//                           ),
//                         ),
//                         const SizedBox(height: 16),
//                         ElevatedButton.icon(
//                           onPressed: () => _shareRecipe(context, recette),
//                           icon: const Icon(Icons.share_rounded),
//                           label: const Text("Partager la recette"),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: primaryColor,
//                             foregroundColor: Colors.white,
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 24,
//                               vertical: 12,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ============================================================
//   // WIDGETS
//   // ============================================================

//   /// 🔹 TILES D'INFORMATIONS
//   Widget _buildInfoTiles(Recette recette, bool isDarkMode) {
//     return SizedBox(
//       height: 100,
//       child: ListView(
//         scrollDirection: Axis.horizontal,
//         children: [
//           _InfoTile(
//             icon: Icons.timer_rounded,
//             label: "Préparation",
//             value: recette.tempsPreparation,
//             isDarkMode: isDarkMode,
//           ),
//           _InfoTile(
//             icon: Icons.local_fire_department_rounded,
//             label: "Cuisson",
//             value: recette.tempsCuisson,
//             isDarkMode: isDarkMode,
//           ),
//           _InfoTile(
//             icon: Icons.category_rounded,
//             label: "Catégorie",
//             value: recette.categorie,
//             isDarkMode: isDarkMode,
//           ),
//           _InfoTile(
//             icon: Icons.restaurant_rounded,
//             label: "Portions",
//             value: "4 pers.",
//             isDarkMode: isDarkMode,
//           ),
//         ],
//       ),
//     );
//   }

//   /// 🔹 TITRE DE SECTION
//   Widget _buildSectionTitle(
//     BuildContext context, {
//     required IconData icon,
//     required String title,
//     required bool isDarkMode,
//   }) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: primaryColor.withOpacity(0.15),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Icon(
//             icon,
//             color: primaryColor,
//             size: 20,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Text(
//           title,
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.w600,
//             color: isDarkMode ? Colors.white : Colors.black87,
//           ),
//         ),
//       ],
//     );
//   }

//   /// 🔹 CARTE ÉTAPE
//   Widget _buildStepCard({
//     required int index,
//     required String etape,
//     required bool isDarkMode,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF6F6F6),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: isDarkMode
//               ? Colors.grey.shade800.withOpacity(0.3)
//               : Colors.grey.shade200.withOpacity(0.5),
//           width: 1,
//         ),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 34,
//             height: 34,
//             decoration: BoxDecoration(
//               gradient: const LinearGradient(
//                 colors: [secondaryColor, primaryColor],
//               ),
//               shape: BoxShape.circle,
//             ),
//             child: Center(
//               child: Text(
//                 "${index + 1}",
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 14,
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Text(
//               etape,
//               softWrap: true,
//               style: TextStyle(
//                 fontSize: 15,
//                 height: 1.6,
//                 color: isDarkMode ? Colors.white : Colors.black87,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ============================================================
//   // ACTIONS
//   // ============================================================

//   void _shareRecipe(BuildContext context, Recette recette) {
//     final ingredientsList = recette.ingredients
//         .map((i) => "- ${i.nom}: ${i.quantite}")
//         .join('\n');

//     final stepsList = recette.etapes
//         .asMap()
//         .entries
//         .map((entry) => "${entry.key + 1}. ${entry.value}")
//         .join('\n\n');

//     final message = """
// 🍽️ *${recette.titre}*

// 📋 *Ingrédients:*
// $ingredientsList

// 👨‍🍳 *Préparation:*
// $stepsList

// ⏱️ Préparation: ${recette.tempsPreparation}
// 🔥 Cuisson: ${recette.tempsCuisson}

// ✨ Recette partagée depuis WÂNRITÊYO
// 🇧🇯 Cuisine béninoise
// """;

//     Share.share(message);
//   }
// }

// // ============================================================
// // WIDGET INFO TILE
// // ============================================================
// class _InfoTile extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;
//   final bool isDarkMode;

//   const _InfoTile({
//     required this.icon,
//     required this.label,
//     required this.value,
//     required this.isDarkMode,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 100,
//       margin: const EdgeInsets.only(right: 12),
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF5F5F5),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(
//           color: isDarkMode
//               ? Colors.grey.shade800.withOpacity(0.3)
//               : Colors.grey.shade200.withOpacity(0.5),
//           width: 1,
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Icon(icon, color: primaryColor, size: 22),
//           const SizedBox(height: 6),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 11,
//               color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             value,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w600,
//               color: isDarkMode ? Colors.white : Colors.black87,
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
import 'package:share_plus/share_plus.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/widgets/ingredients_widget.dart';

class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    final HomeController homeController = Get.find<HomeController>();
    final Recette recette = Get.arguments as Recette;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      body: CustomScrollView(
        slivers: [
          // ============================================================
          // 🔥 HERO IMAGE
          // ============================================================
          SliverAppBar(
            pinned: true,
            expandedHeight: 300,
            backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
            elevation: 0,
            leading: Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                  size: 24,
                ),
                onPressed: () {
                  // 🔹 Utiliser Navigator directement au lieu de Get.back()
                  Navigator.of(context).pop();
                },
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  recette.titre,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              centerTitle: true,
              background: Stack(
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
                        size: 60,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  // 🔹 Gradient
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.7),
                          Colors.black.withOpacity(0.1),
                        ],
                      ),
                    ),
                  ),
                  
                  // 🔹 Bouton FAVORI
                  Positioned(
                    top: 50,
                    right: 16,
                    child: Obx(() {
                      final isFavorite = homeController.isFavorite(recette);

                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.25),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: Icon(
                            isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            color: isFavorite ? Colors.red.shade400 : Colors.black87,
                          ),
                          iconSize: 28,
                          onPressed: () {
                            homeController.toggleFavorite(recette);
                            
                            // 🔹 Utiliser ScaffoldMessenger au lieu de Get.snackbar
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  isFavorite 
                                      ? 'Retiré des favoris' 
                                      : 'Ajouté aux favoris',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                duration: const Duration(seconds: 2),
                                backgroundColor: isFavorite
                                    ? Colors.red.shade700
                                    : Colors.green.shade700,
                                behavior: SnackBarBehavior.floating,
                                margin: const EdgeInsets.all(16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }),
                  ),
                  
                  // 🔹 Bouton PARTAGER
                  Positioned(
                    top: 110,
                    right: 16,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.share_rounded,
                          color: Colors.black87,
                          size: 24,
                        ),
                        onPressed: () => _shareRecipe(context, recette),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ============================================================
          // 📄 CONTENU
          // ============================================================
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  // 🔹 TITRE
                  Text(
                    recette.titre,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : primaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    recette.categorie,
                    style: TextStyle(
                      fontSize: 14,
                      color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 🔹 INFO TILES
                  _buildInfoTiles(recette, isDarkMode),

                  const SizedBox(height: 24),

                  // 🔹 INGRÉDIENTS
                  _buildSectionTitle(
                    context,
                    icon: Icons.shopping_basket_rounded,
                    title: "Ingrédients",
                    isDarkMode: isDarkMode,
                  ),
                  const SizedBox(height: 12),

                  IngredientsWidget(
                    isDarkMode: isDarkMode,
                    ingredients: recette.ingredients,
                  ),

                  const SizedBox(height: 30),

                  // 🔹 ÉTAPES
                  _buildSectionTitle(
                    context,
                    icon: Icons.format_list_numbered_rounded,
                    title: "Étapes de préparation",
                    isDarkMode: isDarkMode,
                  ),
                  const SizedBox(height: 12),

                  ...recette.etapes.asMap().entries.map((entry) {
                    final index = entry.key;
                    final etape = entry.value;

                    return _buildStepCard(
                      index: index,
                      etape: etape,
                      isDarkMode: isDarkMode,
                    );
                  }),

                  const SizedBox(height: 40),

                  // 🔹 BON APPÉTIT
                  Center(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.restaurant_rounded,
                          size: 48,
                          color: primaryColor,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Bonne dégustation ! 🍽️",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: isDarkMode ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "N'hésitez pas à partager votre création",
                          style: TextStyle(
                            fontSize: 14,
                            color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () => _shareRecipe(context, recette),
                          icon: const Icon(Icons.share_rounded),
                          label: const Text("Partager la recette"),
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
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // WIDGETS
  // ============================================================

  Widget _buildInfoTiles(Recette recette, bool isDarkMode) {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _InfoTile(
            icon: Icons.timer_rounded,
            label: "Préparation",
            value: recette.tempsPreparation,
            isDarkMode: isDarkMode,
          ),
          _InfoTile(
            icon: Icons.local_fire_department_rounded,
            label: "Cuisson",
            value: recette.tempsCuisson,
            isDarkMode: isDarkMode,
          ),
          _InfoTile(
            icon: Icons.category_rounded,
            label: "Catégorie",
            value: recette.categorie,
            isDarkMode: isDarkMode,
          ),
          _InfoTile(
            icon: Icons.restaurant_rounded,
            label: "Portions",
            value: "4 pers.",
            isDarkMode: isDarkMode,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool isDarkMode,
  }) {
    return Row(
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
            size: 20,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: isDarkMode ? Colors.white : Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildStepCard({
    required int index,
    required String etape,
    required bool isDarkMode,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF6F6F6),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode
              ? Colors.grey.shade800.withOpacity(0.3)
              : Colors.grey.shade200.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [secondaryColor, primaryColor],
              ),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                "${index + 1}",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              etape,
              softWrap: true,
              style: TextStyle(
                fontSize: 15,
                height: 1.6,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // ACTIONS
  // ============================================================

  void _shareRecipe(BuildContext context, Recette recette) {
    final ingredientsList = recette.ingredients
        .map((i) => "- ${i.nom}: ${i.quantite}")
        .join('\n');

    final stepsList = recette.etapes
        .asMap()
        .entries
        .map((entry) => "${entry.key + 1}. ${entry.value}")
        .join('\n\n');

    final message = """
🍽️ *${recette.titre}*

📋 *Ingrédients:*
$ingredientsList

👨‍🍳 *Préparation:*
$stepsList

⏱️ Préparation: ${recette.tempsPreparation}
🔥 Cuisson: ${recette.tempsCuisson}

✨ Recette partagée depuis WÂNRITÊYO
🇧🇯 Cuisine béninoise
""";

    Share.share(message);
  }
}

// ============================================================
// WIDGET INFO TILE
// ============================================================
class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isDarkMode;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode
              ? Colors.grey.shade800.withOpacity(0.3)
              : Colors.grey.shade200.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: primaryColor, size: 22),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/widgets/ingredients_widget.dart';

class RecipePage extends StatelessWidget {
  final HomeController _homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    final Recette recette = Get.arguments as Recette;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            /// 🔥 HERO IMAGE
            SliverAppBar(
              pinned: true,
              expandedHeight: 280,
              backgroundColor: Colors.transparent,
              iconTheme: IconThemeData(
                color: isDarkMode ? Colors.white : Colors.white,
              ),
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  recette.titre.tr,
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode ? Colors.white : primaryColor),
                ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      recette.image,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.65),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 20,
                      right: 16,
                      child: Obx(() {
                        final isFavorite = _homeController.isFavorite(recette);

                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.15),
                                blurRadius: 6,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: IconButton(
                            icon: Icon(
                              isFavorite
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              color: isFavorite ? secondaryColor : Colors.black,
                            ),
                            iconSize: 26,
                            onPressed: () {
                              _homeController.toggleFavorite(recette);
                            },
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),

            /// 📄 CONTENT
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    /// ℹ️ INFO CARDS
                    SizedBox(
                      height: 100,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _infoTile(
                            icon: Icons.timer,
                            label: "Préparation",
                            value: recette.tempsPreparation,
                            isDarkMode: isDarkMode,
                          ),
                          _infoTile(
                            icon: Icons.local_fire_department,
                            label: "Cuisson",
                            value: recette.tempsCuisson,
                            isDarkMode: isDarkMode,
                          ),
                          _infoTile(
                            icon: Icons.restaurant,
                            label: "Catégorie",
                            value: recette.categorie,
                            isDarkMode: isDarkMode,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    /// 🧺 INGRÉDIENTS
                    _sectionTitle(
                      context,
                      icon: Icons.shopping_basket,
                      title: "Ingrédients",
                      isDarkMode: isDarkMode,
                    ),

                    const SizedBox(height: 12),

                    ingredientsGridView(
                      isDarkMode: isDarkMode,
                      ingredients: recette.ingredients,
                    ),

                    const SizedBox(height: 30),

                    /// 📝 ÉTAPES
                    _sectionTitle(
                      context,
                      icon: Icons.format_list_numbered,
                      title: "Étapes de préparation",
                      isDarkMode: isDarkMode,
                    ),

                    const SizedBox(height: 12),

                    ...recette.etapes.asMap().entries.map((entry) {
                      final index = entry.key;
                      final etape = entry.value;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isDarkMode
                              ? const Color(0xFF1E1E1E)
                              : const Color(0xFFF6F6F6),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: secondaryColor,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  "${index + 1}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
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
                                  fontSize: 15.5,
                                  height: 1.6,
                                  color:
                                      isDarkMode ? Colors.white : Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 SECTION TITLE
  Widget _sectionTitle(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool isDarkMode,
  }) {
    return Row(
      children: [
        Icon(icon, color: primaryColor),
        const SizedBox(width: 8),
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
        ),
      ],
    );
  }

  /// 🔹 INFO TILE
  Widget _infoTile({
    required IconData icon,
    required String label,
    required String value,
    required bool isDarkMode,
  }) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: primaryColor),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

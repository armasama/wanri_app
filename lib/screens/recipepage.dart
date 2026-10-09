import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/widgets/ingredients_widget.dart';

class RecipePage extends StatefulWidget {
  const RecipePage({super.key});

  @override
  State<RecipePage> createState() => _RecipePageState();
}

class _RecipePageState extends State<RecipePage> {
  final Set<int> _completedSteps = {};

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
            actions: [
              Obx(() {
                final isFavorite = homeController.isFavorite(recette);

                return IconButton(
                  tooltip: isFavorite
                      ? 'Retirer des favoris'
                      : 'Ajouter aux favoris',
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.white,
                    shape: const CircleBorder(),
                  ),
                  icon: Icon(
                    isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    color: isFavorite ? Colors.red.shade400 : Colors.black87,
                  ),
                  onPressed: () {
                    homeController.toggleFavorite(recette);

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
                );
              }),
              IconButton(
                tooltip: 'Partager la recette',
                style: IconButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black87,
                  shape: const CircleBorder(),
                ),
                icon: const Icon(Icons.share_rounded),
                onPressed: () => _shareRecipe(context, recette),
              ),
              const SizedBox(width: 8),
            ],
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              titlePadding: const EdgeInsetsDirectional.only(
                start: 72,
                end: 112,
                bottom: 16,
              ),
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

                  if (recette.etapes.isNotEmpty) ...[
                    Row(
                      children: [
                        Text(
                          'Progression',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isDarkMode
                                ? Colors.grey.shade300
                                : Colors.grey.shade700,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '${_completedSteps.length} sur ${recette.etapes.length} terminées',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDarkMode
                                ? Colors.grey.shade400
                                : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: _completedSteps.length / recette.etapes.length,
                        minHeight: 6,
                        backgroundColor: isDarkMode
                            ? Colors.grey.shade800
                            : Colors.grey.shade200,
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(primaryColor),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () => setState(() => _completedSteps.clear()),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          minimumSize: Size.zero,
                        ),
                        icon: Icon(
                          Icons.restart_alt_rounded,
                          color: primaryColor,
                          size: 18,
                        ),
                        label: const Text(
                          'Réinitialiser',
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],

                  if (recette.etapes.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        'Les étapes ne sont pas encore disponibles.',
                        style: TextStyle(
                          color: isDarkMode
                              ? Colors.grey.shade400
                              : Colors.grey.shade700,
                        ),
                      ),
                    )
                  else
                    ...recette.etapes.asMap().entries.map((entry) {
                      final index = entry.key;
                      final etape = entry.value;

                      return _buildStepRow(
                        index: index,
                        etape: etape,
                        isDarkMode: isDarkMode,
                        isLast: index == recette.etapes.length - 1,
                        isCompleted: _completedSteps.contains(index),
                        onToggle: () {
                          setState(() {
                            if (!_completedSteps.add(index)) {
                              _completedSteps.remove(index);
                            }
                          });
                        },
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
                          "À vous de jouer en cuisine !",
                          style: TextStyle(
                            fontSize: 14,
                            color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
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
    return Row(
      children: [
        Expanded(
          child: _InfoTile(
            icon: Icons.timer_rounded,
            label: "Préparation",
            value: recette.tempsPreparation,
            isDarkMode: isDarkMode,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _InfoTile(
            icon: Icons.local_fire_department_rounded,
            label: "Cuisson",
            value: recette.tempsCuisson,
            isDarkMode: isDarkMode,
          ),
        ),
      ],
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

  Widget _buildStepRow({
    required int index,
    required String etape,
    required bool isDarkMode,
    required bool isLast,
    required bool isCompleted,
    required VoidCallback onToggle,
  }) {
    return Column(
      children: [
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? primaryColor
                          : primaryColor.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: isCompleted
                          ? const Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 20,
                            )
                          : Text(
                              '${index + 1}',
                              style: const TextStyle(
                                color: primaryColor,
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
                        color: isCompleted
                            ? (isDarkMode
                                ? Colors.grey.shade500
                                : Colors.grey.shade600)
                            : (isDarkMode ? Colors.white : Colors.black87),
                        decoration:
                            isCompleted ? TextDecoration.lineThrough : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (!isLast)
          Divider(
            height: 1,
            indent: 48,
            color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200,
          ),
      ],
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

✨ Recette partagée depuis WANRI
🇧🇯 Cuisine béninoise
""";

    Share.share(message);
  }
}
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
      width: double.infinity,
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
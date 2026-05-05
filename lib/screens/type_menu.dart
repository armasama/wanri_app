import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/services/recette_service.dart';
import 'package:wanriteyo/screens/constants.dart';

class RecettesParCategorie extends StatelessWidget {
  RecettesParCategorie({super.key});

  final RecetteService _service = RecetteService();

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    final args = Get.arguments as Map<String, dynamic>;
    final String type = args["type"];
    final String value = args["value"];

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.black,
        ),
        title: Text(
          type == "categorie"
              ? "Recettes ${value.tr}"
              : "Résultats pour ${value.tr}",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: isDarkMode ? Colors.white : primaryColor,
          ),
        ),
      ),
      body: FutureBuilder<List<Recette>>(
        future: _service.chargerRecettes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const _LoadingState();
          }

          if (snapshot.hasError) {
            return _ErrorState(message: snapshot.error.toString());
          }

          final recettes = snapshot.data ?? [];

          List<Recette> recettesFiltrees = type == "categorie"
              ? _service.filtrerParCategorie(recettes, value)
              : _service.rechercheGlobale(recettes, value);

          if (recettesFiltrees.isEmpty) {
            return _EmptyState(value: value);
          }

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
            itemCount: recettesFiltrees.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 0.75,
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              recette.image,
              fit: BoxFit.cover,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.65),
                    Colors.black.withOpacity(0.15),
                  ],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  recette.titre,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                    height: 1.25,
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

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: primaryColor),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;

  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          "Une erreur est survenue\n$message",
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String value;

  const _EmptyState({required this.value});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.restaurant_menu_outlined,
            size: 64,
            color: Colors.grey,
          ),
          const SizedBox(height: 12),
          Text(
            "Aucune recette trouvée pour \"$value\"",
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// ignore_for_file: unused_field

import 'dart:async';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wanriteyo/models/productModel.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/services/recette_service.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:wanriteyo/services/product_service.dart';
import 'package:wanriteyo/services/seller_service.dart';

int extractMinutes(String input) {
  final hExp = RegExp(r'(\d+)\s*h');
  final mExp = RegExp(r'(\d+)\s*min|\b(\d+)\b');

  int hours = 0;
  int minutes = 0;

  final hMatch = hExp.firstMatch(input);
  if (hMatch != null) hours = int.parse(hMatch.group(1)!);

  final mMatch = mExp.firstMatch(input.replaceAll(hExp, ''));
  if (mMatch != null) {
    minutes = int.parse(mMatch.group(1) ?? mMatch.group(2)!);
  }

  return hours * 60 + minutes;
}

// ============================================================
// PAGE D'ACCUEIL
// ============================================================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  final HomeController _homeController = Get.find<HomeController>();
  final RecetteService _service = RecetteService();

  final ProductService _productService = ProductService();

  List<ProductModel> _products = [];
  StreamSubscription<List<ProductModel>>? _productsSubscription;

  List<Recette> _recettes = [];
  List<Recette> _filtrees = [];
  List<Recette> _randomRecettes = [];
  List<Recette> _quickRecettes = [];

  bool _dataLoaded = false;
  bool _isConnected = true;
  bool _dialogShown = false;
  bool _appFullyStarted = false;

  // 🔹 Flag pour éviter les doubles appels de completeFlexibleUpdate
  bool _isCompleting = false;
  // 🔹 StreamSubscription pour annuler l'écoute
  StreamSubscription<InstallStatus>? _updateSubscription;

  late PageController _pageController;
  int _currentPage = 0;

  AppUpdateInfo? _updateInfo;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(viewportFraction: 0.88);
    _chargerDonnees();

    _chargerProduits();

    WidgetsBinding.instance.addObserver(this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _appFullyStarted = true;
      _checkInternetAndPrompt();
    });

    _homeController.textEditingController.clear();

  // 🔹 Snackbar de bienvenue après le premier build
  WidgetsBinding.instance.addPostFrameCallback((_) {
    _showWelcomeSnackbar();
  }); 
   
  }

void _showWelcomeSnackbar() {
  // 🔹 Utiliser ScaffoldMessenger au lieu de Get.snackbar
  Future.delayed(const Duration(milliseconds: 800), () {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.restaurant_menu_rounded,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Bienvenue sur WANRI 👋',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Découvrez 46 recettes béninoises authentiques !',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        backgroundColor: primaryColor,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 4),
      ),
    );
  });
}
  @override
  void dispose() {
    _pageController.dispose();
    _updateSubscription?.cancel(); // 🔹 Annuler l'écoute
    _productsSubscription?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _appFullyStarted) {
      _checkInternetAndPrompt();
    }
  }

  void _chargerProduits() {
    _productsSubscription = _productService.getActiveProducts().listen(
      (products) {
        if (!mounted) return;

        setState(() {
          _products = products;

          if (_products.isEmpty) {
            _currentPage = 0;
          } else if (_currentPage >= _products.length) {
            _currentPage = 0;
          }
        });

      },
      onError: (error) {
        debugPrint('Erreur chargement produits Firestore: $error');
      },
    );
  }

  Future<void> _chargerDonnees() async {
    try {
      final recettes = await _service.chargerRecettes();
      setState(() {
        _recettes = recettes;
        _filtrees = recettes;
        _randomRecettes = List<Recette>.from(recettes)..shuffle();
        _quickRecettes = recettes
            .where((r) =>
                extractMinutes(r.tempsPreparation) +
                    extractMinutes(r.tempsCuisson) <=
                30)
            .toList();
        _dataLoaded = true;
      });
    } catch (e) {
      if (mounted) {
        Get.snackbar(
          'Erreur',
          'Impossible de charger les recettes',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.shade100,
          colorText: Colors.red.shade900,
        );
      }
    }
  }

  Future<bool> _checkInternetConnection() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  Future<void> _checkInternetAndPrompt() async {
    _isConnected = await _checkInternetConnection();
    if (!_isConnected) {
      _showInternetDialog();
    } else {
      _checkForUpdates();
    }
  }

  void _showInternetDialog() {
    if (!mounted || _dialogShown) return;

    _dialogShown = true;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (con) => AlertDialog(
        title: const Text("Connexion Internet désactivée"),
        content: const Text(
          "Pour vérifier les mises à jour, il est recommandé d'activer votre connexion Internet.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              _dialogShown = false;
              Navigator.of(con).pop();
            },
            child: const Text("Ignorer"),
          ),
          TextButton(
            onPressed: () {
              _dialogShown = false;
              Navigator.of(con).pop();
              AppSettings.openAppSettings(type: AppSettingsType.wifi);
            },
            child: const Text("Activer"),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // 🔹 VÉRIFICATION DES MISES À JOUR (CORRIGÉE)
  // ============================================================
  Future<void> _checkForUpdates() async {
    try {
      final updateInfo = await InAppUpdate.checkForUpdate();

      if (!mounted) return;

      setState(() {
        _updateInfo = updateInfo;
      });

      // 🔹 Aucune mise à jour disponible
      if (updateInfo.updateAvailability != UpdateAvailability.updateAvailable) {
        debugPrint('✅ Aucune mise à jour disponible');
        return;
      }

      debugPrint('📦 Mise à jour disponible');

      // 🔹 Si déjà téléchargé → installer directement
      if (updateInfo.installStatus == InstallStatus.downloaded) {
        debugPrint('📥 Mise à jour déjà téléchargée → installation');
        if (!_isCompleting) {
          _isCompleting = true;
          await InAppUpdate.completeFlexibleUpdate();
        }
        return;
      }

      // 🔹 Lancer le téléchargement flexible
      await InAppUpdate.startFlexibleUpdate();
      debugPrint('⏳ Téléchargement de la mise à jour lancé...');

      // 🔹 Annuler l'ancienne écoute si elle existe
      await _updateSubscription?.cancel();

      // 🔹 Écouter l'état du téléchargement
      _updateSubscription = InAppUpdate.installUpdateListener.listen(
        (status) async {
          debugPrint('📥 Statut mise à jour: $status');

          if (status == InstallStatus.downloaded) {
            // 🔹 Téléchargement TERMINÉ → on peut installer
            if (!_isCompleting) {
              _isCompleting = true;
              debugPrint('✅ Téléchargement terminé → installation');
              await InAppUpdate.completeFlexibleUpdate();
            }
          } else if (status == InstallStatus.failed) {
            debugPrint('❌ Échec du téléchargement');
            _isCompleting = false;
          } else if (status == InstallStatus.canceled) {
            debugPrint('⚠️ Téléchargement annulé');
            _isCompleting = false;
          }
        },
      );
    } catch (e) {
      debugPrint('❌ Erreur vérification mise à jour: $e');
    }
  }

  void _navigateToSearch(String query) {
    if (query.isEmpty) return;

    _homeController.searchFocusNode.unfocus();
    _homeController.textEditingController.clear();

    Get.toNamed(
      '/searchCategory',
      arguments: {
        "type": "search",
        "value": query,
      },
    );
  }

  void _navigateToCategory(String category) {
    _homeController.searchFocusNode.unfocus();
    Get.toNamed(
      '/searchCategory',
      arguments: {
        "type": "categorie",
        "value": category,
      },
    );
  }

  void _navigateToRecipe(Recette recette) {
    _homeController.searchFocusNode.unfocus();
    Get.toNamed("/recipepage", arguments: recette);
  }

  void _navigateToAllRecipes() async {
    _homeController.searchFocusNode.unfocus();
    try {
      final recettes = await _service.chargerRecettes();
      if (recettes.isNotEmpty) {
        Get.toNamed("/allrecipes", arguments: recettes);
      }
    } catch (_) {
      Get.snackbar(
        "Erreur",
        "Impossible de charger les recettes.",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ============================================================
  // BUILD
  // ============================================================
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      body: SafeArea(
        bottom: true,
        child: Scrollbar(
          child: RefreshIndicator(
            onRefresh: _refreshRandom,
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(0, 80, 0, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildHeader(isDarkMode),
                  _buildSearchBar(isDarkMode),
                  const SizedBox(height: 16),
                  _buildFeaturedRecipe(isDarkMode),
                  const SizedBox(height: 20),
                  _buildCategoriesSection(isDarkMode),
                  const SizedBox(height: 10),
                  _buildCategoriesList(isDarkMode),
                  const SizedBox(height: 20),
                  _buildRecettesSection(isDarkMode),
                  const SizedBox(height: 10),
                  _buildRecettesList(),
                  const SizedBox(height: 20),
                  _buildYogourtCarousel(isDarkMode),
                  const SizedBox(height: 20),
                  _buildQuickRecipes(isDarkMode),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // WIDGETS
  // ============================================================

  Widget _buildHeader(bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Nàsúbà 👋🏿',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
              color: isDarkMode ? Colors.orange.shade300 : secondaryColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'On mange quoi ?',
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w800,
              color: isDarkMode ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar(bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: (isDarkMode ? Colors.black : primaryColor)
                  .withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          controller: _homeController.textEditingController,
          focusNode: _homeController.searchFocusNode,
          onChanged: (value) {
            if (value.isEmpty) {
              _homeController.searchFocusNode.unfocus();
            }
          },
          onSubmitted: _navigateToSearch,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search_rounded, color: primaryColor),
            suffixIcon: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.tune_rounded,
                  color: primaryColor,
                  size: 18,
                ),
              ),
            ),
            hintStyle: TextStyle(
              color: isDarkMode ? Colors.white70 : Colors.grey.shade700,
            ),
            hintText: 'Ingrédient, plat, envie...',
            filled: true,
            fillColor: isDarkMode ? Colors.grey.shade900 : Colors.grey.shade100,
            contentPadding: const EdgeInsets.symmetric(vertical: 18),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedRecipe(bool isDarkMode) {
    if (!_dataLoaded || _randomRecettes.isEmpty) {
      return const SizedBox.shrink();
    }

    final recette = _randomRecettes.first;
    final minutes = extractMinutes(recette.tempsPreparation) +
        extractMinutes(recette.tempsCuisson);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: () => _navigateToRecipe(recette),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: 220,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  recette.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade300,
                    child: const Icon(Icons.restaurant, size: 40),
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.7),
                        Colors.black.withOpacity(0.18),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: 14,
                  left: 14,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.96),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'À DÉCOUVRIR',
                      style: TextStyle(
                        color: primaryColor,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 16,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              recette.titre,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(
                                  Icons.access_time_rounded,
                                  color: Colors.white,
                                  size: 15,
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  minutes > 0
                                      ? '$minutes min'
                                      : recette.tempsPreparation,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.16),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoriesSection(bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Catégories",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : primaryColor,
            ),
          ),
          GestureDetector(
            onTap: () {
              _homeController.searchFocusNode.unfocus();
              Get.toNamed('/allcategories');
            },
            child: Text(
              "Tout voir >",
              style: TextStyle(
                fontSize: 16,
                color: isDarkMode ? Colors.white : secondaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesList(bool isDarkMode) {
    if (!_dataLoaded) {
      return const SizedBox(
        height: 80,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final categories = _recettes.map((r) => r.categorie).toSet().toList();
    final Map<String, String> categoryImages = {
      'Plat principal': 'assets/image/prin.jpg',
      'Accompagnement': 'assets/image/abloo.webp',
      'Sauce': 'assets/image/sau.jpg',
      'Dessert': 'assets/image/des.jpg',
      'Entrée': 'assets/image/entree.jpg',
      'Snacks': 'assets/image/tale.png',
      'Boisson': 'assets/image/entree.jpg',
    };

    return SizedBox(
      height: 72,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final image = categoryImages[category] ?? 'assets/images/default.jpg';

          return Padding(
            padding: EdgeInsets.only(
              left: index == 0 ? 20 : 0,
              right: index == categories.length - 1 ? 20 : 10,
            ),
            child: GestureDetector(
              onTap: () => _navigateToCategory(category),
              child: Container(
                width: 150,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: isDarkMode ? Colors.grey.shade900 : Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isDarkMode
                        ? Colors.grey.shade800
                        : Colors.grey.shade200,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        image,
                        width: 46,
                        height: 46,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          width: 46,
                          height: 46,
                          color: Colors.grey.shade300,
                          child: const Icon(
                            Icons.restaurant,
                            color: Colors.grey,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        category,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isDarkMode ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildRecettesSection(bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'D’autres idées',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : primaryColor,
            ),
          ),
          GestureDetector(
            onTap: _navigateToAllRecipes,
            child: Text(
              "Tout voir >",
              style: TextStyle(
                fontSize: 16,
                color: isDarkMode ? Colors.white : secondaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecettesList() {
    if (!_dataLoaded) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final recettesToShow = _randomRecettes.skip(1).take(5).toList();

    return SizedBox(
      height: 230,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: recettesToShow.length,
        itemBuilder: (context, index) {
          final recette = recettesToShow[index];
          return _buildRecipeCard(
            recette: recette,
            onTap: () => _navigateToRecipe(recette),
            showTime: true,
            time: extractMinutes(recette.tempsPreparation) +
                extractMinutes(recette.tempsCuisson),
          );
        },
      ),
    );
  }

  Widget _buildYogourtCarousel(bool isDarkMode) {
    if (_products.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      height: 260,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "À commander",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : primaryColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _products.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final product = _products[index];

                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                          Image.asset(
                            product.imageAsset,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: Colors.grey.shade300,
                              child: const Icon(
                                Icons.image_not_supported,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                          Container(
                            color: Colors.black.withOpacity(0.5),
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  product.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                ),
                                child: Text(
                                  product.price,
                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ElevatedButton(
                                  onPressed: () => _orderOnWhatsApp(product),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: primaryColor,
                                    minimumSize:
                                        const Size(double.infinity, 40),
                                  ),
                                  child: const Text(
                                    "Commander",
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                            ],
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          if (_products.length > 1) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _products.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: _currentPage == index ? 10 : 6,
                  height: _currentPage == index ? 10 : 6,
                  decoration: BoxDecoration(
                    color: _currentPage == index ? primaryColor : Colors.grey,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildQuickRecipes(bool isDarkMode) {
    if (!_dataLoaded) {
      return const SizedBox(
        height: 200,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final recettesToShow = _quickRecettes.take(5).toList();

    return SizedBox(
      height: 260,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Recettes rapides ⚡",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : primaryColor,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    _homeController.searchFocusNode.unfocus();
                    Get.toNamed('/quickrecipes', arguments: _recettes);
                  },
                  child: Text(
                    "Tout voir >",
                    style: TextStyle(
                      fontSize: 16,
                      color: isDarkMode ? Colors.white : secondaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              scrollDirection: Axis.horizontal,
              itemCount: recettesToShow.length,
              itemBuilder: (context, index) {
                final recette = recettesToShow[index];

                return _buildRecipeCard(
                  recette: recette,
                  onTap: () => _navigateToRecipe(recette),
                  showTime: true,
                  time: extractMinutes(recette.tempsPreparation) +
                      extractMinutes(recette.tempsCuisson),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // CARTE RECETTE RÉUTILISABLE
  // ============================================================

  Widget _buildRecipeCard({
    required Recette recette,
    required VoidCallback onTap,
    required bool showTime,
    int? time,
  }) {
    final totalMinutes = time ??
        extractMinutes(recette.tempsPreparation) +
            extractMinutes(recette.tempsCuisson);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 176,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            fit: StackFit.expand,
            children: [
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
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.72),
                      Colors.black.withOpacity(0.02),
                      Colors.black.withOpacity(0.08),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.94),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    recette.categorie,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: primaryColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      recette.titre,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        if (showTime)
                          Row(
                            children: [
                              const Icon(
                                Icons.access_time,
                                color: Colors.white,
                                size: 15,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                totalMinutes > 0
                                    ? '$totalMinutes min'
                                    : recette.tempsPreparation,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        const Spacer(),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _orderOnWhatsApp(ProductModel product) async {
debugPrint('==============================');
debugPrint('PRODUIT : ${product.name}');
debugPrint('PRODUCT ID : ${product.id}');
debugPrint('SELLER ID : ${product.sellerId}');
final seller = await SellerService().getSeller(product.sellerId);
debugPrint('SELLER TROUVÉ : ${seller != null}');

    if (seller != null) {
debugPrint('SELLER NAME : ${seller.name}');
debugPrint('SELLER WHATSAPP : "${seller.whatsapp}"');
debugPrint('SELLER ACTIVE : ${seller.active}');
    }

    // Récupérer la vendeuse liée au produit
    //final seller = await SellerService().getSeller(product.sellerId);

    if (seller == null || !seller.active || seller.whatsapp.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "Impossible de trouver les informations de la vendeuse.",
            ),
          ),
        );
      }
      return;
    }

    // Enregistrer le clic dans Firebase Analytics
    await FirebaseAnalytics.instance.logEvent(
      name: 'whatsapp_order_click',
      parameters: {
        'seller_id': product.sellerId,
        'seller_name': seller.name,
        'product_id': product.id,
        'product_name': product.name,
        'price': product.price,
      },
    );

    final message = "Bonjour, je viens de l'application WANRI. "
        "Je souhaite commander : ${product.name} (${product.price})";

    final uri = Uri.parse(
      "https://wa.me/${seller.whatsapp}?text=${Uri.encodeComponent(message)}",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Impossible d'ouvrir WhatsApp"),
        ),
      );
    }
  }
  // ============================================================
  // REFRESH
  // ============================================================

  Future<void> _refreshRandom() async {
    setState(() {
      _randomRecettes.shuffle();
      _homeController.textEditingController.clear();
    });
  }
}

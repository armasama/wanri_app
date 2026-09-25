// ignore_for_file: unused_field

import 'dart:async';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wanriteyo/models/yoghoutModel.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/services/recette_service.dart';
import 'package:wanriteyo/screens/constants.dart';

// 🔹 Données des yaourts
List<YogurtProduct> yogurtList = [
  YogurtProduct(
    name: "Yaourt nature",
    image: "assets/1.jpeg",
    price: "500 FCFA",
  ),
  YogurtProduct(
    name: "Déguê",
    image: "assets/2.jpeg",
    price: "500 FCFA",
  ),
  YogurtProduct(
    name: "Yaourt nature",
    image: "assets/3.jpeg",
    price: "1000 FCFA",
  ),
  YogurtProduct(
    name: "Dêguê",
    image: "assets/4.jpeg",
    price: "1000 FCFA",
  ),
];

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
  Timer? _carouselTimer;

  AppUpdateInfo? _updateInfo;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(viewportFraction: 0.85);
    _startAutoScroll();

    _chargerDonnees();

    WidgetsBinding.instance.addObserver(this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _appFullyStarted = true;
      _checkInternetAndPrompt();
    });

    _homeController.textEditingController.clear();
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    _pageController.dispose();
    _updateSubscription?.cancel(); // 🔹 Annuler l'écoute
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _appFullyStarted) {
      _checkInternetAndPrompt();
    }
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

  void _startAutoScroll() {
    _carouselTimer?.cancel();
    _carouselTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        _currentPage = (_currentPage + 1) % yogurtList.length;
      });

      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  void _restartAutoScroll() {
    _startAutoScroll();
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
                  const SizedBox(height: 20),
                  _buildCategoriesSection(isDarkMode),
                  const SizedBox(height: 10),
                  _buildCategoriesList(),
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
      padding: const EdgeInsets.all(20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Nàsúbà 👋🏿!,\non mange quoi ?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: isDarkMode ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Recherchez les ingrédients",
                style: TextStyle(
                  fontSize: 16,
                  color: isDarkMode ? Colors.white : Colors.grey,
                ),
              ),
            ],
          ),
          Lottie.asset('assets/json/chef1.json', height: 80),
        ],
      ),
    );
  }

  Widget _buildSearchBar(bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
          prefixIcon: const Icon(Icons.search, color: Colors.grey),
          hintStyle: TextStyle(
            color: isDarkMode ? Colors.white : Colors.black,
          ),
          hintText: 'Rechercher...',
          filled: true,
          fillColor: isDarkMode ? Colors.white : Colors.grey[200],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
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

  Widget _buildCategoriesList() {
    if (!_dataLoaded) {
      return const SizedBox(
        height: 80,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final categories = _recettes.map((r) => r.categorie).toSet().toList();
    final Map<String, String> categoryImages = {
      'Plat principal': 'assets/image/prin.jpg',
      'Accompagnement': 'assets/image/abloo.png',
      'Sauce': 'assets/image/sau.jpg',
      'Dessert': 'assets/image/des.jpg',
      'Entrée': 'assets/image/entree.jpg',
      'Snacks': 'assets/image/tale.png',
      'Boisson': 'assets/image/entree.jpg',
    };

    return Container(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length > 5 ? 5 : categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final image = categoryImages[category] ?? 'assets/images/default.jpg';

          return GestureDetector(
            onTap: () => _navigateToCategory(category),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              width: 140,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      image,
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
                      color: Colors.black.withOpacity(0.4),
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text(
                          category,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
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
            'Recettes',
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

    final recettesToShow = _randomRecettes.take(5).toList();

    return SizedBox(
      height: 240,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: recettesToShow.length,
        itemBuilder: (context, index) {
          final recette = recettesToShow[index];
          return _buildRecipeCard(
            recette: recette,
            onTap: () => _navigateToRecipe(recette),
            showTime: true,
          );
        },
      ),
    );
  }

  Widget _buildYogourtCarousel(bool isDarkMode) {
    return SizedBox(
      height: 300,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Yaourts disponibles 🥛",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDarkMode ? Colors.white : primaryColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: GestureDetector(
              onTapDown: (_) => _carouselTimer?.cancel(),
              onTapUp: (_) => _restartAutoScroll(),
              onTapCancel: _restartAutoScroll,
              child: PageView.builder(
                controller: _pageController,
                itemCount: yogurtList.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final product = yogurtList[index];

                  return Container(
                    width: 200,
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            product.image,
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
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  product.price,
                                  style: const TextStyle(color: Colors.white),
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
                                    style: TextStyle(color: Colors.white),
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
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              yogurtList.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: _currentPage == index ? 12 : 8,
                height: _currentPage == index ? 12 : 8,
                decoration: BoxDecoration(
                  color: _currentPage == index ? primaryColor : Colors.grey,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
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
      height: 280,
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 200,
        margin: const EdgeInsets.symmetric(horizontal: 10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 🔹 Image avec errorBuilder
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
              // 🔹 Overlay sombre
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withOpacity(0.6),
                      Colors.black.withOpacity(0.1),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
              // 🔹 Contenu
              Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      recette.titre,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (showTime)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        children: [
                          const Icon(Icons.access_time,
                              color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            time != null
                                ? "$time min"
                                : recette.tempsPreparation,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 10),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================
  // COMMANDE WHATSAPP
  // ============================================================

  Future<void> _orderOnWhatsApp(YogurtProduct product) async {
    const phone = "22997442888";
    final message =
        "Bonjour, je viens de l'application WANRI. Je souhaite commander : ${product.name} (${product.price})";
    final uri = Uri.parse(
      "https://wa.me/$phone?text=${Uri.encodeComponent(message)}",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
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
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/screens/loading.dart';


class IntroView extends StatefulWidget {
  const IntroView({Key? key}) : super(key: key);

  @override
  State<IntroView> createState() => _IntroViewState();
}

class _IntroViewState extends State<IntroView> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      body: SafeArea(
        child: IntroductionScreen(
          pages: _getPages(isDarkMode),
          onDone: () => _onDone(context),
          onSkip: () => _onDone(context), // Le skip fait la même chose
          showSkipButton: true,
          skip: Text(
            'Passer',
            style: TextStyle(
              color: isDarkMode ? Colors.white70 : fourthColor,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          next: Icon(
            Icons.arrow_forward_rounded,
            color: isDarkMode ? Colors.white : secondaryColor,
            size: 28,
          ),
          done: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDarkMode
                    ? [Colors.grey.shade800, Colors.grey.shade600]
                    : [ secondaryColor, secondaryColor],
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: (isDarkMode ? Colors.grey.shade800 : primaryColor)
                      .withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Text(
              'Go',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                letterSpacing: 0.5,
              ),
            ),
          ),
          dotsDecorator: DotsDecorator(
            size: const Size(10, 10),
            color: isDarkMode ? Colors.grey.shade600 : fifthColor,
            activeSize: const Size(22, 10),
            activeColor: isDarkMode ? Colors.white : secondaryColor,
            activeShape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(25)),
            ),
          ),
          animationDuration: 400,
          globalBackgroundColor: isDarkMode ? Colors.grey.shade900 : Colors.white,
        ),
      ),
    );
  }

  List<PageViewModel> _getPages(bool isDarkMode) {
    final backgroundColor = isDarkMode ? Colors.grey.shade900 : Colors.white;
    final textColor = isDarkMode ? Colors.white : fourthColor;
    final titleColor = isDarkMode ? Colors.white : secondaryColor;

    return [
      PageViewModel(
        title: "Bienvenue sur WANRI",
        body: "Découvrez les meilleures recettes\nmade in 🇧🇯 Bénin",
        image: Center(
          child: Lottie.asset(
            'assets/json/recipe_book.json',
            height: 250,
          ),
        ),
        decoration: PageDecoration(
          pageColor: backgroundColor,
          bodyTextStyle: TextStyle(
            color: textColor,
            fontSize: 19,
            height: 1.5,
          ),
          titleTextStyle: TextStyle(
            color: titleColor,
            fontSize: 30,
            fontWeight: FontWeight.w800,
            height: 1.2,
          ),
          imagePadding: const EdgeInsets.all(20),
          contentMargin: const EdgeInsets.symmetric(horizontal: 24),
        ),
      ),
      PageViewModel(
        title: "Recherche personnalisée",
        body: "Filtrez par catégorie, ingrédient ou nom\npour trouver la recette parfaite",
        image: Center(
          child: Lottie.asset(
            'assets/json/wondering_woman.json',
           
            height: 250,
          ),
        ),
        decoration: PageDecoration(
          pageColor: backgroundColor,
          bodyTextStyle: TextStyle(
            color: textColor,
            fontSize: 19,
            height: 1.5,
          ),
          titleTextStyle: TextStyle(
            color: titleColor,
            fontSize: 30,
            fontWeight: FontWeight.w800,
            height: 1.2,
          ),
          imagePadding: const EdgeInsets.all(20),
          contentMargin: const EdgeInsets.symmetric(horizontal: 24),
        ),
      ),
      PageViewModel(
        title: "Prêt à cuisiner ?",
        body: "Des recettes authentiques à portée de main\npour épater vos convives",
        image: Center(
          child: Lottie.asset(
            'assets/json/chef.json',
           
            height: 250,
          ),
        ),
        decoration: PageDecoration(
          pageColor: backgroundColor,
          bodyTextStyle: TextStyle(
            color: textColor,
            fontSize: 19,
            height: 1.5,
          ),
          titleTextStyle: TextStyle(
            color: titleColor,
            fontSize: 30,
            fontWeight: FontWeight.w800,
            height: 1.2,
          ),
          imagePadding: const EdgeInsets.all(20),
          contentMargin: const EdgeInsets.symmetric(horizontal: 24),
        ),
      ),
    ];
  }

  Future<void> _onDone(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isFirstTime', false);

    if (!mounted) return;

    // Navigator.of(context).pushReplacement(
    //   MaterialPageRoute(builder: (_) =>  TabPages()),
    // );

    Get.offAll(
  () => const LoadingScreen(),
  transition: Transition.fadeIn,
  duration: const Duration(milliseconds: 600),
);
  }
}
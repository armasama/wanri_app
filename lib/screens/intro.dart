import 'package:introduction_screen/introduction_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/screens/tabPage.dart';

class IntroView extends StatefulWidget {
  const IntroView({Key? key}) : super(key: key);

  @override
  State<IntroView> createState() => _IntroViewState();
}

class _IntroViewState extends State<IntroView> {
  @override
  void initState() {
    super.initState();

    // Préchargement du Lottie
    Future.microtask(() {
      precacheImage(
        AssetImage('assets/json/chef.json'),
        context,
      );
    });
  }

  List<PageViewModel> getPages() {
    return [
      PageViewModel(
        title: "Bienvenue sur WÂNRITÊYO",
        body: "Explorez le top des recettes savoureuses made in BENIN",
        image: Center(
          child: //lotie
              Lottie.asset('assets/json/recipe_book.json'),
        ),
        decoration: const PageDecoration(
          pageColor: Colors.white,
          bodyTextStyle: TextStyle(
            color: fourthColor,
            fontSize: 19.0,
          ),
          titleTextStyle: TextStyle(
            color: secondaryColor,
            fontSize: 28.0,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      PageViewModel(
        title: "Personnalisation",
        body:
            "Personnalisez vos recherches avec des filtres par catégorie, ingredient ou recette.",
        image: Center(
          child: Lottie.asset('assets/json/wondering_woman.json'),
        ),
        decoration: const PageDecoration(
          pageColor: Colors.white,
          bodyTextStyle: TextStyle(
            color: fourthColor,
            fontSize: 19.0,
          ),
          titleTextStyle: TextStyle(
            color: secondaryColor,
            fontSize: 28.0,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      PageViewModel(
        //lets get started button with an image
        title: "Êtes-vous prêt?",
        bodyWidget: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Lancez-vous  ",
              style: TextStyle(fontSize: 19.0, color: fourthColor),
            ),
            Icon(Icons.arrow_forward),
          ],
        ),
        image: Center(
          child: Lottie.asset(
            'assets/json/chef.json',
            frameRate: FrameRate.max,
          ),
        ),
        decoration: const PageDecoration(
          pageColor: Colors.white,
          bodyTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 19.0,
          ),
          titleTextStyle: TextStyle(
            color: secondaryColor,
            fontSize: 28.0,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    return SafeArea(
      bottom: true,
      child: IntroductionScreen(
        pages: getPages(),
        onDone: () async {
          SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setBool(
            'isFirstTime', false);
          if (!mounted) return;
          Navigator.of(context)
              .pushReplacement(MaterialPageRoute(builder: (_) => TabPages()));
        },
        showSkipButton: true,
        skip: Text(
          'Passer',
          style: TextStyle(
            color: isDarkMode ? Colors.white : fourthColor,
          ),
        ),
        next: Icon(
          Icons.arrow_forward,
          color: isDarkMode ? Colors.white : fourthColor,
        ),
        done: Icon(
          Icons.arrow_forward,
          color: isDarkMode ? Colors.white : fourthColor,
        ),
        dotsDecorator: const DotsDecorator(
          size: Size(10.0, 10.0),
          color: fifthColor,
          activeSize: Size(22.0, 10.0),
          activeColor: secondaryColor,
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(25.0)),
          ),
        ),
      ),
    );
  }
}


import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/screens/tabPage.dart';

class IntroView extends StatefulWidget {
  const IntroView({Key? key}) : super(key: key);

  @override
  State<IntroView> createState() => _IntroViewState();
}

class _IntroViewState extends State<IntroView> {
  List<PageViewModel> getPages() {
    return [
      PageViewModel(
        title: "Bienvenu dans WÂNRITÊYO",
        body:
            "Explorez des milliers de recettes savoureuses adaptées à vos goûts.",
        image: Center(
          child: //lotie
              Lottie.asset('assets/recipe_book.json'),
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
            "Personnalisez vos repas avec des filtres diététiques et des préférences alimentaires.",
        image: Center(
          child: Lottie.asset('assets/wondering_woman.json'),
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
              "On y va  ",
              style: TextStyle(fontSize: 19.0, color: fourthColor),
            ),
            Icon(Icons.arrow_forward),
            
          ],
        ),
        image: Center(
          child: Lottie.asset(
            'assets/chef.json',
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
    return IntroductionScreen(
      pages: getPages(),
      onDone: () async{
        SharedPreferences preferences= await SharedPreferences.getInstance();
        preferences.setBool("intro", true);
        if (!mounted) return;
      Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => TabPages()));
      },
      showSkipButton: true,
      skip: const Text(
        'Passer',
        style: TextStyle(
          color: fourthColor,
        ),
      ),
      next: const Icon(
        Icons.arrow_forward,
        color: fourthColor,
      ),
      done: const Icon(
        Icons.arrow_forward,
        color: fourthColor,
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
    );
  }
}

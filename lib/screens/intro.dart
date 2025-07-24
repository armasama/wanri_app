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
      //  PageViewModel(
      //     titleWidget: const SizedBox.shrink(), // Pas de titre au-dessus de l'image
      //     bodyWidget: Column(
      //       crossAxisAlignment: CrossAxisAlignment.center,
      //       children: [
      //         const Text(
      //           "Learn how to cook like a chef",
      //           textAlign: TextAlign.center,
      //           style: TextStyle(
      //             fontSize: 24,
      //             fontWeight: FontWeight.bold,
      //             color: Colors.white,
      //           ),
      //         ),
      //         const SizedBox(height: 16),
      //         const Text(
      //           "A social network where you will find many recipes from the world's top chefs",
      //           textAlign: TextAlign.center,
      //           style: TextStyle(
      //             fontSize: 16,
      //             color: Colors.white70,
      //           ),
      //         ),
      //         const SizedBox(height: 24),
      //         ElevatedButton(
      //           onPressed: () {},
      //           style: ElevatedButton.styleFrom(
      //             backgroundColor: Colors.green,
      //             shape: RoundedRectangleBorder(
      //               borderRadius: BorderRadius.circular(30),
      //             ),
      //             padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
      //           ),
      //           child: const Text(
      //             "Get Started",
      //             style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      //           ),
      //         ),
      //       ],
      //     ),
      //     image: Container(
      //       height: 400,
      //       decoration: BoxDecoration(
      //         borderRadius: BorderRadius.circular(16),
      //         image: const DecorationImage(
      //           image: AssetImage('assets/lo.png'), // Remplacez par votre image
      //           fit: BoxFit.cover,
                
      //         ),
      //       ),
      //     ),
      //     decoration: PageDecoration(
      //       imageAlignment: Alignment.topCenter,
      //       pageColor: const Color(0xFF212121), // Couleur de fond
      //       imagePadding: const EdgeInsets.only(bottom: 20),
      //       bodyAlignment: Alignment.center,
      //     ),
      //   ),
      PageViewModel(
        title: "Bienvenu sur WÂNRITÊYO",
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

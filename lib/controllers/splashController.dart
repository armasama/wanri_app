// import 'package:get/get.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:wanriteyo/screens/intro.dart';
// import 'package:wanriteyo/screens/tabPage.dart';

// class SplashController extends GetxController
//     with SingleGetTickerProviderMixin {
//   late AnimationController animationController;
//   late Animation<double> animation;

//   @override
//   void onInit() {
//     super.onInit();
//     animationController = AnimationController(
//       vsync: this,
//       duration: Duration(seconds: 2),
//     );
//     animation = CurvedAnimation(
//       parent: animationController,
//       curve: Curves.easeOut,
//     );
//     animationController.forward();
//     _navigateToHome();
//   }

//   void _navigateToHome() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

//     if (isFirstTime) {
//       await Future.delayed(Duration(seconds: 4));
//       Get.off(() => IntroView(),
//           transition: Transition.fadeIn, duration: Duration(seconds: 1));
//     } else {
//       await Future.delayed(Duration(seconds: 4));
//       Get.off(() => TabPages(),
//           transition: Transition.fadeIn, duration: Duration(seconds: 1));
//     }
//   }

//   @override
//   void onClose() {
//     animationController.dispose();
//     super.onClose();
//   }
// }


import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wanriteyo/screens/intro.dart';
import 'package:wanriteyo/screens/tabPage.dart';

class SplashController extends GetxController
    with SingleGetTickerProviderMixin {
  // ================= ANIMATIONS =================
  late AnimationController _animationController;
  late AnimationController _textController;
  late AnimationController _loaderController;
  late AnimationController _versionController;

  // 🔹 Getters publics pour les animations
  late Animation<double> animation; // Gardé pour compatibilité
  late Animation<double> scaleAnimation;
  late Animation<double> fadeAnimation;
  late Animation<double> textAnimation;
  late Animation<double> loaderAnimation;
  late Animation<double> versionAnimation;

  @override
  void onInit() {
    super.onInit();

    // 🔹 Initialiser les contrôleurs d'animation
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _loaderController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _versionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    // 🔹 Définir les animations
    // Animation principale (pour compatibilité avec l'ancien code)
    animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );

    scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutBack,
      ),
    );

    fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOut),
      ),
    );

    textAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _textController,
        curve: Curves.easeOut,
      ),
    );

    loaderAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _loaderController,
        curve: Curves.easeOut,
      ),
    );

    versionAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _versionController,
        curve: Curves.easeOut,
      ),
    );

    // 🔹 Démarrer les animations
    _animationController.forward();

    // 🔹 Démarrer les animations séquentielles
    Future.delayed(const Duration(milliseconds: 400), () {
      _textController.forward();
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      _loaderController.forward();
    });

    Future.delayed(const Duration(milliseconds: 1200), () {
      _versionController.forward();
    });

    // 🔹 Naviguer après 4 secondes (votre logique existante)
    _navigateToHome();
  }

  // ================= NAVIGATION (votre logique existante) =================
  void _navigateToHome() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isFirstTime = prefs.getBool('isFirstTime') ?? true;

    if (isFirstTime) {
      await Future.delayed(const Duration(seconds: 4));
      if (Get.isRegistered<SplashController>()) {
        Get.off(() => const IntroView(),
            transition: Transition.fadeIn, duration: const Duration(seconds: 1));
      }
    } else {
      await Future.delayed(const Duration(seconds: 4));
      if (Get.isRegistered<SplashController>()) {
        Get.off(() =>  TabPages(),
            transition: Transition.fadeIn, duration: const Duration(seconds: 1));
      }
    }
  }

  @override
  void onClose() {
    _animationController.dispose();
    _textController.dispose();
    _loaderController.dispose();
    _versionController.dispose();
    super.onClose();
  }
}
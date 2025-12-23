import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:wanriteyo/screens/intro.dart';

class SplashController extends GetxController
    with SingleGetTickerProviderMixin {
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void onInit() {
    super.onInit();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 6),
    );
    animation = CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOut,
    );
    animationController.forward();
    _navigateToHome();
  }

  void _navigateToHome() async {
    await Future.delayed(Duration(seconds: 4));
    Get.off(() => IntroView(),
        transition: Transition.fadeIn, duration: Duration(seconds: 1));
  }
  //  void _navigateToHome() async {
  //   await Future.delayed(Duration(seconds: 4));
  //   Get.off(() => HomePage(), transition: Transition.fadeIn, duration: Duration(seconds: 1));
  // }

  @override
  void onClose() {
    animationController.dispose();
    super.onClose();
  }
}

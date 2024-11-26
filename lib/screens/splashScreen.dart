import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wanriteyo/controllers/splashController.dart';
import 'package:wanriteyo/screens/constants.dart';


class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final SplashController controller = Get.put(SplashController());

    return Scaffold(
      body: Stack(
        children: [
          // Fond dégradé animé
          AnimatedContainer(
            duration: Duration(seconds: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF7F7AA), // Première couleur du dégradé
        Color(0xFFF7F7AA),
                ],
              ),
            ),
          ),
          // Contenu central
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: controller.animation,
                  child: Image.asset(
                    'assets/lo.png',
                    width: 150,
                    height: 180,
                  ),
                ),
                SizedBox(height: 20),
              
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wanriteyo/controllers/splashController.dart';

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
              color: Colors.white,
              // gradient: LinearGradient(
              //   begin: Alignment.topLeft,
              //   end: Alignment.bottomRight,
              //   colors: [
              //     // primaryColor, // Première couleur du dégradé
              //     // secondaryColor,
              //     Colors.white,
              //   ],
              // ),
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
                    'assets/logo.png',
                    width: 200,
                    height: 220,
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

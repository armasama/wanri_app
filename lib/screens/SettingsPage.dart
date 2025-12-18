import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/config/theme_provider.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/screens/constants.dart';

// ignore: must_be_immutable
class SettingsPage extends StatelessWidget {
  HomeController _homeController = Get.find();

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      // appBar: AppBar(
      //   title: Text(
      //     "Paramètres",
      //     style: context.textTheme.displayLarge!.copyWith(
      //         fontSize: 20,
      //         color:
      //             isDarkMode ? Colors.white : primaryColor),
      //   ),
      //   leading: IconButton(
      //     onPressed: () {
      //       Navigator.pop(context);
      //     },
      //     icon: Icon(Icons.arrow_back),
      //     color: primaryColor,
      //   ),
      // ),
      body: SafeArea(
        child: Container(
          child: ListView(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                padding: const EdgeInsets.fromLTRB(
                  0,
                  80,
                  0,
                  100, // 🔥 IMPORTANT : espace pour la navbar
                ),
                child: Column(
                  children: [
                    ListTile(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                      tileColor: isDarkMode
                          ? Colors.grey.shade800
                          : Colors.grey.shade300,
                      title: Text(
                        isDarkMode ? "Mode Clair" : "Mode Sombre",
                        style: context.textTheme.displayMedium!.copyWith(
                            fontSize: 20,
                            color: isDarkMode ? Colors.white : primaryColor),
                      ),
                      leading: Icon(
                        isDarkMode ? Icons.light_mode : Icons.dark_mode,
                        color: isDarkMode ? Colors.white : primaryColor,
                      ),
                      trailing: Switch(
                        value: isDarkMode,
                        onChanged: (value) {
                          _homeController.ToggleTheme(value);
                        },
                      ),
                    ),
                    Text("A propos de l'app"),
                    Text("Donnez un avis whatsapp ou mail"),
                    Text("Politique de confidentialite"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

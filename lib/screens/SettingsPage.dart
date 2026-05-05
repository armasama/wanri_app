import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wanriteyo/screens/politique.dart';
import 'package:wanriteyo/utils/network_utils.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    final Color backgroundColor = isDarkMode ? Colors.black : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            16,
            80,
            16,
            120, // 🔥 espace pour la bottom navbar
          ),
          children: [
            // 🔹 TITRE
            Text(
              "Paramètres",
              style: context.textTheme.displayLarge!.copyWith(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : primaryColor,
              ),
            ),

            // // 🔹 SECTION APPARENCE
            // const _SectionTitle(title: "Apparence"),
            // const SizedBox(height: 8),

            // Container(
            //   decoration: BoxDecoration(
            //     color: cardColor,
            //     borderRadius: BorderRadius.circular(18),
            //   ),
            //   child: SwitchListTile(
            //     value: isDarkMode,
            //     onChanged: (value) {
            //       _homeController.ToggleTheme(value);
            //     },
            //     title: Text(
            //       isDarkMode ? "Mode clair" : "Mode sombre",
            //       style: TextStyle(
            //         fontSize: 16,
            //         fontWeight: FontWeight.w600,
            //         color: textColor,
            //       ),
            //     ),
            //     secondary: Icon(
            //       isDarkMode ? Icons.light_mode : Icons.dark_mode,
            //       color: primaryColor,
            //     ),
            //   ),
            // ),

            const SizedBox(height: 30),

            // 🔹 SECTION INFOS
            const _SectionTitle(title: "Informations"),
            const SizedBox(height: 8),

            _SettingsTile(
              icon: Icons.info_outline_rounded,
              title: "À propos de l'application",
              isDarkMode: isDarkMode,
              onTap: () {
                Get.toNamed('/about');
              },
            ),

            _SettingsTile(
              icon: Icons.star_rate_rounded,
              title: "Donner un avis",
              isDarkMode: isDarkMode,
              onTap: () {
                //   Get.toNamed('/review');
                //  openPlayStore();
                final context = Get.overlayContext;

                ScaffoldMessenger.of(context!).showSnackBar(
                  SnackBar(
                    content: Text("Bientôt disponible"),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: Colors.redAccent,
                  ),
                );
              },
            ),

            _SettingsTile(
              icon: Icons.privacy_tip_outlined,
              title: "Politique de confidentialité",
              isDarkMode: isDarkMode,
              onTap: () async {
                final hasInternet = await NetworkUtils.hasInternet();

                if (!hasInternet) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Row(
                        children: const [
                          Icon(Icons.wifi_off, color: Colors.white),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              "Veuillez activer votre connexion internet pour consulter la politique de confidentialité.",
                            ),
                          ),
                        ],
                      ),
                      backgroundColor: Colors.redAccent,
                      behavior: SnackBarBehavior.floating,
                      margin: const EdgeInsets.all(16),
                      duration: const Duration(seconds: 3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  );
                  return;
                }

                Get.to(() => const PrivacyPolicyPage());
              },
            ),

            const SizedBox(height: 40),

            // 🔹 FOOTER
            Center(
              child: Text(
                "WÂNRITÊYO © 2025",
                style: TextStyle(
                  color:
                      isDarkMode ? Colors.grey.shade500 : Colors.grey.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> openPlayStore() async {
  final url = Uri.parse(
    "https://play.google.com/store/apps/details?id=TON_PACKAGE_NAME",
  );
  if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
    throw 'Impossible d’ouvrir le Play Store';
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.textTheme.titleLarge!.copyWith(
        fontWeight: FontWeight.bold,
        color: Colors.grey,
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDarkMode;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.onTap,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: primaryColor),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        trailing: Icon(
          Icons.chevron_right_rounded,
          color: isDarkMode ? Colors.grey : Colors.black54,
        ),
      ),
    );
  }
}

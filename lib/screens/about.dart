import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/config/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/screens/politique.dart';
import 'package:wanriteyo/utils/network_utils.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : primaryColor,
        ),
        title: Text(
          "À propos",
          style: TextStyle(
            color: isDarkMode ? Colors.white : primaryColor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _header(isDarkMode),
            const SizedBox(height: 24),
            _infoCard(
              icon: Icons.restaurant_menu,
              title: "WÂNRITÊYO",
              subtitle:
                  "Une application dédiée aux recettes béninoises traditionnelles et modernes.",
              isDarkMode: isDarkMode,
            ),
            _infoCard(
              icon: Icons.flag,
              title: "Origine",
              subtitle: "Made with ❤️ au Bénin",
              isDarkMode: isDarkMode,
            ),
            // _infoCard(
            //   icon: Icons.code,
            //   title: "Développement",
            //   subtitle: "Développée avec Flutter",
            //   isDarkMode: isDarkMode,
            // ),
            _infoCard(
              icon: Icons.info_outline,
              title: "Version",
              subtitle: "v1.0.0",
              isDarkMode: isDarkMode,
            ),
            const SizedBox(height: 24),
            _sectionTitle("Contact & Support", isDarkMode),
            const SizedBox(height: 12),
            _actionTile(
              icon: Icons.mail_outline,
              title: "Nous contacter",
              subtitle: "armasama7@gmail.com",
              onTap: () {
                Get.snackbar(
                  "Contact",
                  "armasama7@gmail.com",
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              isDarkMode: isDarkMode,
            ),
            const SizedBox(height: 12),
            _actionTile(
              icon: Icons.star_rate_rounded,
              title: "Donner un avis",
              subtitle: "Votre avis compte beaucoup",
              onTap: () {
                Get.snackbar(
                  "Avis",
                  "Bientôt disponible",
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              isDarkMode: isDarkMode,
            ),
            const SizedBox(height: 12),
            _actionTile(
              icon: Icons.privacy_tip_outlined,
              title: "Politique de confidentialité",
              subtitle: "Lire nos conditions",
              onTap: () async {
              final hasInternet = await NetworkUtils.hasInternet();

                if (!hasInternet) {
                  Get.snackbar(
                    "Connexion requise",
                    "Veuillez activer votre connexion internet pour consulter la politique de confidentialité.",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.red.shade600,
                    colorText: Colors.white,
                    margin: const EdgeInsets.all(16),
                    borderRadius: 12,
                    icon: const Icon(Icons.wifi_off, color: Colors.white),
                    duration: const Duration(seconds: 3),
                  );
                  return;
                }

                Get.to(() => const PrivacyPolicyPage());
              },
              isDarkMode: isDarkMode,
            ),
            const SizedBox(height: 30),
            Center(
              child: Text(
                "© 2025 WÂNRITÊYO",
                style: TextStyle(
                  color: isDarkMode
                      ? Colors.grey.shade500
                      : Colors.grey.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Header avec logo / icône
  Widget _header(bool isDarkMode) {
    return Column(
      children: [
        Container(
          width: 90,
          height: 90,
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Image.asset(
                    'assets/lo.png',
                    width: 150,
                    height: 180,
                  ),
        ),
        const SizedBox(height: 12),
        Text(
          "WÂNRITÊYO",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : primaryColor,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          "Recettes béninoises authentiques",
          style: TextStyle(
            fontSize: 15,
            color:
                isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
          ),
        ),
      ],
    );
  }

  // 🔹 Card info
  Widget _infoCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isDarkMode,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            isDarkMode ? Colors.grey.shade900 : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: primaryColor, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: isDarkMode
                        ? Colors.grey.shade400
                        : Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Titre section
  Widget _sectionTitle(String title, bool isDarkMode) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: isDarkMode ? Colors.white : primaryColor,
      ),
    );
  }

  // 🔹 Boutons cliquables
  Widget _actionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool isDarkMode,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      tileColor:
          isDarkMode ? Colors.grey.shade900 : Colors.grey.shade200,
      leading: Icon(icon, color: primaryColor),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    );
  }
}

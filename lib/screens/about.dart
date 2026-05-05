import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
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
            // _infoCard(
            //   icon: Icons.flag,
            //   title: "Origine",
            //   subtitle: "Made with ❤️ au Bénin",
            //   isDarkMode: isDarkMode,
            // ),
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
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: const Text("Contact Bientôt disponible"),
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: Colors.redAccent,
                  ),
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
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: const Text("Avis Bientôt disponible"),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Colors.redAccent,
                ));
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

  // 🔹 Header avec logo / icône
  Widget _header(bool isDarkMode) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 120,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/logo.png',
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Text(
        //   "WÂNRITÊYO",
        //   style: TextStyle(
        //     fontSize: 26,
        //     fontWeight: FontWeight.bold,
        //     color: isDarkMode ? Colors.white : primaryColor,
        //   ),
        // ),
        const SizedBox(height: 6),
        Text(
          "Recettes béninoises authentiques",
          style: TextStyle(
            fontSize: 15,
            color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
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
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: primaryColor,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                    color: isDarkMode ? Colors.grey.shade400 : Colors.black,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.4,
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.06),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: primaryColor,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDarkMode ? Colors.grey.shade400 : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: isDarkMode
                          ? Colors.grey.shade400
                          : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.grey,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}

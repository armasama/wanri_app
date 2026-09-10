// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/screens/constants.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:wanriteyo/screens/politique.dart';
// import 'package:wanriteyo/utils/network_utils.dart';

// class SettingsPage extends StatelessWidget {
//   SettingsPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

//     final Color backgroundColor = isDarkMode ? Colors.black : Colors.white;

//     return Scaffold(
//       backgroundColor: backgroundColor,
//       body: SafeArea(
//         child: ListView(
//           padding: const EdgeInsets.fromLTRB(
//             16,
//             80,
//             16,
//             120, // 🔥 espace pour la bottom navbar
//           ),
//           children: [
//             // 🔹 TITRE
//             Text(
//               "Paramètres",
//               style: context.textTheme.displayLarge!.copyWith(
//                 fontSize: 28,
//                 fontWeight: FontWeight.bold,
//                 color: isDarkMode ? Colors.white : primaryColor,
//               ),
//             ),

//             // // 🔹 SECTION APPARENCE
//             // const _SectionTitle(title: "Apparence"),
//             // const SizedBox(height: 8),

//             // Container(
//             //   decoration: BoxDecoration(
//             //     color: cardColor,
//             //     borderRadius: BorderRadius.circular(18),
//             //   ),
//             //   child: SwitchListTile(
//             //     value: isDarkMode,
//             //     onChanged: (value) {
//             //       _homeController.ToggleTheme(value);
//             //     },
//             //     title: Text(
//             //       isDarkMode ? "Mode clair" : "Mode sombre",
//             //       style: TextStyle(
//             //         fontSize: 16,
//             //         fontWeight: FontWeight.w600,
//             //         color: textColor,
//             //       ),
//             //     ),
//             //     secondary: Icon(
//             //       isDarkMode ? Icons.light_mode : Icons.dark_mode,
//             //       color: primaryColor,
//             //     ),
//             //   ),
//             // ),

//             const SizedBox(height: 30),

//             // 🔹 SECTION INFOS
//             const _SectionTitle(title: "Informations"),
//             const SizedBox(height: 8),

//             _SettingsTile(
//               icon: Icons.info_outline_rounded,
//               title: "À propos de l'application",
//               isDarkMode: isDarkMode,
//               onTap: () {
//                 Get.toNamed('/about');
//               },
//             ),

//             _SettingsTile(
//               icon: Icons.star_rate_rounded,
//               title: "Donner un avis",
//               isDarkMode: isDarkMode,
//               onTap: () {
//                 //   Get.toNamed('/review');
//                 //  openPlayStore();
//                 final context = Get.overlayContext;

//                 ScaffoldMessenger.of(context!).showSnackBar(
//                   SnackBar(
//                     content: Text("Bientôt disponible"),
//                     behavior: SnackBarBehavior.floating,
//                     backgroundColor: Colors.redAccent,
//                   ),
//                 );
//               },
//             ),

//             _SettingsTile(
//               icon: Icons.privacy_tip_outlined,
//               title: "Politique de confidentialité",
//               isDarkMode: isDarkMode,
//               onTap: () async {
//                 final hasInternet = await NetworkUtils.hasInternet();

//                 if (!hasInternet) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                       content: Row(
//                         children: const [
//                           Icon(Icons.wifi_off, color: Colors.white),
//                           SizedBox(width: 10),
//                           Expanded(
//                             child: Text(
//                               "Veuillez activer votre connexion internet pour consulter la politique de confidentialité.",
//                             ),
//                           ),
//                         ],
//                       ),
//                       backgroundColor: Colors.redAccent,
//                       behavior: SnackBarBehavior.floating,
//                       margin: const EdgeInsets.all(16),
//                       duration: const Duration(seconds: 3),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                   );
//                   return;
//                 }

//                 Get.to(() => const PrivacyPolicyPage());
//               },
//             ),

//             const SizedBox(height: 40),

//             // 🔹 FOOTER
//             Center(
//               child: Text(
//                 "WÂNRITÊYO © 2025",
//                 style: TextStyle(
//                   color:
//                       isDarkMode ? Colors.grey.shade500 : Colors.grey.shade700,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// Future<void> openPlayStore() async {
//   final url = Uri.parse(
//     "https://play.google.com/store/apps/details?id=TON_PACKAGE_NAME",
//   );
//   if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
//     throw 'Impossible d’ouvrir le Play Store';
//   }
// }

// class _SectionTitle extends StatelessWidget {
//   final String title;

//   const _SectionTitle({required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return Text(
//       title,
//       style: context.textTheme.titleLarge!.copyWith(
//         fontWeight: FontWeight.bold,
//         color: Colors.grey,
//       ),
//     );
//   }
// }

// class _SettingsTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final VoidCallback onTap;
//   final bool isDarkMode;

//   const _SettingsTile({
//     required this.icon,
//     required this.title,
//     required this.onTap,
//     required this.isDarkMode,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: ListTile(
//         onTap: onTap,
//         leading: Icon(icon, color: primaryColor),
//         title: Text(
//           title,
//           style: TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.w600,
//             color: isDarkMode ? Colors.white : Colors.black,
//           ),
//         ),
//         trailing: Icon(
//           Icons.chevron_right_rounded,
//           color: isDarkMode ? Colors.grey : Colors.black54,
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wanriteyo/screens/politique.dart';
import 'package:wanriteyo/utils/network_utils.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _appVersion = '1.0.0';

  @override
  void initState() {
    super.initState();
    _getAppVersion();
  }

  Future<void> _getAppVersion() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      setState(() {
        _appVersion = packageInfo.version;
      });
    } catch (_) {
      // Ignorer les erreurs
    }
  }

  // ============================================================
  // ACTIONS
  // ============================================================

  Future<void> _shareApp() async {
    final String message =
        "🍽️ Découvrez WÂNRITÊYO, l'application de recettes béninoises !\n"
        "Téléchargez-la ici : https://play.google.com/store/apps/details?id=com.wanriapp.wanriteyo";

    try {
      await Share.share(message);
    } catch (e) {
      _showSnackbar(
        message: "Impossible de partager",
        isError: true,
      );
    }
  }

  Future<void> _rateApp() async {
    final url = Uri.parse(
      "https://play.google.com/store/apps/details?id=com.wanriapp.wanriteyo",
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      _showSnackbar(
        message: "Impossible d'ouvrir le Play Store",
        isError: true,
      );
    }
  }

  Future<void> _openPrivacyPolicy() async {
    final hasInternet = await NetworkUtils.hasInternet();

    if (!hasInternet) {
      _showSnackbar(
        message: "Veuillez activer votre connexion internet",
        isError: true,
        duration: 3,
      );
      return;
    }

    Get.to(() => const PrivacyPolicyPage());
  }

  void _showSnackbar({
    required String message,
    bool isError = false,
    int duration = 2,
  }) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle,
              color: Colors.white,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        duration: Duration(seconds: duration),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  // ============================================================
  // BUILD
  // ============================================================
  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 80, 16, 120),
          children: [
            // 🔹 TITRE
            _buildHeader(isDarkMode),

            const SizedBox(height: 24),

            // 🔹 SECTION APPARENCE
            const _SectionTitle(title: "Apparence"),
            const SizedBox(height: 8),

            _SettingsTile(
              icon: isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              title: isDarkMode ? "Passer en mode clair" : "Passer en mode sombre",
              isDarkMode: isDarkMode,
              onTap: () {
                themeProvider.toggleTheme();
                // Sauvegarder la préférence
                controller.toggleTheme(!isDarkMode);
              },
              showTrailing: false,
            ),

            const SizedBox(height: 20),

            // 🔹 SECTION GÉNÉRALES
            const _SectionTitle(title: "Général"),
            const SizedBox(height: 8),

            _SettingsTile(
              icon: Icons.share_rounded,
              title: "Partager l'application",
              isDarkMode: isDarkMode,
              onTap: _shareApp,
            ),

            _SettingsTile(
              icon: Icons.star_rate_rounded,
              title: "Noter l'application",
              isDarkMode: isDarkMode,
              onTap: _rateApp,
            ),

            _SettingsTile(
              icon: Icons.privacy_tip_outlined,
              title: "Politique de confidentialité",
              isDarkMode: isDarkMode,
              onTap: _openPrivacyPolicy,
            ),

            const SizedBox(height: 20),

            // 🔹 SECTION À PROPOS
            const _SectionTitle(title: "À propos"),
            const SizedBox(height: 8),

            _SettingsTile(
              icon: Icons.info_outline_rounded,
              title: "À propos de WÂNRITÊYO",
              isDarkMode: isDarkMode,
              onTap: () {
                Get.toNamed('/about');
              },
            ),

            _SettingsTile(
              icon: Icons.feedback_rounded,
              title: "Envoyer un feedback",
              isDarkMode: isDarkMode,
              onTap: () {
                _sendFeedback();
              },
            ),

            const SizedBox(height: 30),

            // 🔹 VERSION
            Center(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Version $_appVersion",
                      style: TextStyle(
                        fontSize: 12,
                        color: primaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "WÂNRITÊYO © 2025",
                    style: TextStyle(
                      color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // WIDGETS
  // ============================================================

  Widget _buildHeader(bool isDarkMode) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [primaryColor, thirdColor],
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(
            Icons.settings_rounded,
            color: Colors.white,
            size: 24,
          ),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Paramètres",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: isDarkMode ? Colors.white : primaryColor,
              ),
            ),
            Text(
              "Personnalisez votre expérience",
              style: TextStyle(
                fontSize: 14,
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _sendFeedback() async {
    final email = "armasama7@gmail.com";
    final subject = "Feedback WÂNRITÊYO";
    final body = "Bonjour,\n\nJe souhaite partager un retour sur l'application :\n\n";

    final url = Uri.parse(
      "mailto:$email?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}",
    );

    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      _showSnackbar(
        message: "Impossible d'ouvrir l'application email",
        isError: true,
      );
    }
  }
}

// ============================================================
// WIDGET SECTION TITRE
// ============================================================
class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

// ============================================================
// WIDGET TILE PARAMÈTRE
// ============================================================
class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDarkMode;
  final bool showTrailing;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.onTap,
    required this.isDarkMode,
    this.showTrailing = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDarkMode
              ? Colors.grey.shade800.withOpacity(0.3)
              : Colors.grey.shade200.withOpacity(0.5),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    icon,
                    color: primaryColor,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: isDarkMode ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
                if (showTrailing)
                  Icon(
                    Icons.chevron_right_rounded,
                    color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
                    size: 22,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
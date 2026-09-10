// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:provider/provider.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/screens/constants.dart';
// import 'package:wanriteyo/screens/politique.dart';
// import 'package:wanriteyo/utils/network_utils.dart';

// class AboutPage extends StatelessWidget {
//   const AboutPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final isDarkMode = themeProvider.themeMode == ThemeMode.dark;

//     return Scaffold(
//       backgroundColor: isDarkMode ? Colors.black : Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         iconTheme: IconThemeData(
//           color: isDarkMode ? Colors.white : primaryColor,
//         ),
//         title: Text(
//           "À propos",
//           style: TextStyle(
//             color: isDarkMode ? Colors.white : primaryColor,
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: SafeArea(
//         child: ListView(
//           padding: const EdgeInsets.all(16),
//           children: [
//             _header(isDarkMode),
//             const SizedBox(height: 24),
//             _infoCard(
//               icon: Icons.restaurant_menu,
//               title: "WÂNRITÊYO",
//               subtitle:
//                   "Une application dédiée aux recettes béninoises traditionnelles et modernes.",
//               isDarkMode: isDarkMode,
//             ),
//             // _infoCard(
//             //   icon: Icons.flag,
//             //   title: "Origine",
//             //   subtitle: "Made with ❤️ au Bénin",
//             //   isDarkMode: isDarkMode,
//             // ),
//             // _infoCard(
//             //   icon: Icons.code,
//             //   title: "Développement",
//             //   subtitle: "Développée avec Flutter",
//             //   isDarkMode: isDarkMode,
//             // ),
//             _infoCard(
//               icon: Icons.info_outline,
//               title: "Version",
//               subtitle: "v1.0.0",
//               isDarkMode: isDarkMode,
//             ),
//             const SizedBox(height: 24),
//             _sectionTitle("Contact & Support", isDarkMode),
//             const SizedBox(height: 12),
//             _actionTile(
//               icon: Icons.mail_outline,
//               title: "Nous contacter",
//               subtitle: "armasama7@gmail.com",
//               onTap: () {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(
//                     content: const Text("Contact Bientôt disponible"),
//                     behavior: SnackBarBehavior.floating,
//                     backgroundColor: Colors.redAccent,
//                   ),
//                 );
//               },
//               isDarkMode: isDarkMode,
//             ),
//             const SizedBox(height: 12),
//             _actionTile(
//               icon: Icons.star_rate_rounded,
//               title: "Donner un avis",
//               subtitle: "Votre avis compte beaucoup",
//               onTap: () {
//                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//                   content: const Text("Avis Bientôt disponible"),
//                   behavior: SnackBarBehavior.floating,
//                   backgroundColor: Colors.redAccent,
//                 ));
//               },
//               isDarkMode: isDarkMode,
//             ),
//             const SizedBox(height: 12),
//             _actionTile(
//               icon: Icons.privacy_tip_outlined,
//               title: "Politique de confidentialité",
//               subtitle: "Lire nos conditions",
//               onTap: () async {
//                 final hasInternet = await NetworkUtils.hasInternet();

//                 if (!hasInternet) {
//                   Get.snackbar(
//                     "Connexion requise",
//                     "Veuillez activer votre connexion internet pour consulter la politique de confidentialité.",
//                     snackPosition: SnackPosition.BOTTOM,
//                     backgroundColor: Colors.red.shade600,
//                     colorText: Colors.white,
//                     margin: const EdgeInsets.all(16),
//                     borderRadius: 12,
//                     icon: const Icon(Icons.wifi_off, color: Colors.white),
//                     duration: const Duration(seconds: 3),
//                   );
//                   return;
//                 }

//                 Get.to(() => const PrivacyPolicyPage());
//               },
//               isDarkMode: isDarkMode,
//             ),
//             const SizedBox(height: 30),
//             Center(
//               child: Text(
//                 "© 2025 WÂNRITÊYO",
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

//   // 🔹 Header avec logo / icône
//   Widget _header(bool isDarkMode) {
//     return Column(
//       children: [
//         Container(
//           width: 100,
//           height: 120,
//           decoration: const BoxDecoration(
//             shape: BoxShape.circle,
//             color: Colors.white,
//           ),
//           child: ClipOval(
//             child: Image.asset(
//               'assets/logo.png',
//               fit: BoxFit.cover,
//             ),
//           ),
//         ),
//         const SizedBox(height: 12),
//         // Text(
//         //   "WÂNRITÊYO",
//         //   style: TextStyle(
//         //     fontSize: 26,
//         //     fontWeight: FontWeight.bold,
//         //     color: isDarkMode ? Colors.white : primaryColor,
//         //   ),
//         // ),
//         const SizedBox(height: 6),
//         Text(
//           "Recettes béninoises authentiques",
//           style: TextStyle(
//             fontSize: 15,
//             color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
//           ),
//         ),
//       ],
//     );
//   }

//   // 🔹 Card info
//   Widget _infoCard({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required bool isDarkMode,
//   }) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 14),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.08),
//             blurRadius: 12,
//             offset: const Offset(0, 6),
//           ),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             width: 44,
//             height: 44,
//             decoration: BoxDecoration(
//               color: primaryColor.withOpacity(0.12),
//               shape: BoxShape.circle,
//             ),
//             child: Icon(
//               icon,
//               color: primaryColor,
//               size: 22,
//             ),
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                     height: 1.3,
//                     color: isDarkMode ? Colors.grey.shade400 : Colors.black,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 Text(
//                   subtitle,
//                   style: TextStyle(
//                     fontSize: 14,
//                     height: 1.4,
//                     color: isDarkMode
//                         ? Colors.grey.shade400
//                         : Colors.grey.shade700,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // 🔹 Titre section
//   Widget _sectionTitle(String title, bool isDarkMode) {
//     return Text(
//       title,
//       style: TextStyle(
//         fontSize: 18,
//         fontWeight: FontWeight.bold,
//         color: isDarkMode ? Colors.white : primaryColor,
//       ),
//     );
//   }

//   // 🔹 Boutons cliquables
//   Widget _actionTile({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//     required bool isDarkMode,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 12),
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//         decoration: BoxDecoration(
//           color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.06),
//               blurRadius: 10,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             Container(
//               width: 42,
//               height: 42,
//               decoration: BoxDecoration(
//                 color: primaryColor.withOpacity(0.12),
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 icon,
//                 color: primaryColor,
//                 size: 22,
//               ),
//             ),
//             const SizedBox(width: 14),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     title,
//                     style: TextStyle(
//                       fontSize: 15,
//                       fontWeight: FontWeight.w600,
//                       color: isDarkMode ? Colors.grey.shade400 : Colors.black,
//                     ),
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     subtitle,
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: isDarkMode
//                           ? Colors.grey.shade400
//                           : Colors.grey.shade600,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const Icon(
//               Icons.chevron_right_rounded,
//               color: Colors.grey,
//               size: 22,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/screens/politique.dart';
import 'package:wanriteyo/utils/network_utils.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  // 🔹 Données centralisées
  static const String appVersion = '1.0.0';
  static const String contactEmail = 'armasama7@gmail.com';
  static const String appName = 'WÂNRITÊYO';

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {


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
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: _buildAppBar(isDarkMode),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildHeader(isDarkMode),
            const SizedBox(height: 24),
            _buildInfoCards(isDarkMode),
            const SizedBox(height: 24),
            _buildSectionTitle("Contact & Support", isDarkMode),
            const SizedBox(height: 12),
            _buildActionTiles(context, isDarkMode),
            const SizedBox(height: 30),
            _buildFooter(isDarkMode),
          ],
        ),
      ),
    );
  }

  // ============================================================
  PreferredSizeWidget _buildAppBar(bool isDarkMode) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_rounded,
          color: isDarkMode ? Colors.white : Colors.black87,
        ),
        onPressed: () => Get.back(),
      ),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.info_outline_rounded,
              color: primaryColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "À propos",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : primaryColor,
            ),
          ),
        ],
      ),
      centerTitle: false,
    );
  }

  // ============================================================
  Widget _buildHeader(bool isDarkMode) {
    return Column(
      children: [
        // 🔹 Logo
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: primaryColor.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/logo.png',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: primaryColor,
                child: const Icon(
                  Icons.restaurant_rounded,
                  color: Colors.white,
                  size: 50,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // 🔹 Titre
        Text(
          AboutPage.appName,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : primaryColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          "Recettes béninoises authentiques",
          style: TextStyle(
            fontSize: 15,
            color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            "Version ${AboutPage.appVersion}",
            style: TextStyle(
              fontSize: 12,
              color: primaryColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  Widget _buildInfoCards(bool isDarkMode) {
    return Column(
      children: [
        _InfoCard(
          icon: Icons.restaurant_menu_rounded,
          title: "Notre mission",
          subtitle:
              "WÂNRITÊYO est une application dédiée à la valorisation des recettes béninoises, pour les faire découvrir et partager à travers le monde.",
          isDarkMode: isDarkMode,
        ),
        const SizedBox(height: 12),
        _InfoCard(
          icon: Icons.flag_rounded,
          title: "Origine",
          subtitle: "Bénin",
          isDarkMode: isDarkMode,
        ),
        const SizedBox(height: 12),
        // _InfoCard(
        //   icon: Icons.code_rounded,
        //   title: "Technologie",
        //   subtitle: "Développée avec Flutter",
        //   isDarkMode: isDarkMode,
        // ),
      ],
    );
  }

  // ============================================================
  Widget _buildSectionTitle(String title, bool isDarkMode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  Widget _buildActionTiles(BuildContext context, bool isDarkMode) {
    return Column(
      children: [
        _ActionTile(
          icon: Icons.mail_outline_rounded,
          title: "Nous contacter",
          subtitle: AboutPage.contactEmail,
          isDarkMode: isDarkMode,
          onTap: () => _sendEmail(context),
        ),
        const SizedBox(height: 12),
        _ActionTile(
          icon: Icons.star_rate_rounded,
          title: "Donner un avis",
          subtitle: "Votre avis compte beaucoup",
          isDarkMode: isDarkMode,
          onTap: () => _rateApp(),
        ),
        const SizedBox(height: 12),
        _ActionTile(
          icon: Icons.privacy_tip_outlined,
          title: "Politique de confidentialité",
          subtitle: "Lire nos conditions",
          isDarkMode: isDarkMode,
          onTap: () => _openPrivacyPolicy(context),
        ),
      ],
    );
  }

  // ============================================================
  Widget _buildFooter(bool isDarkMode) {
    return Center(
      child: Column(
        children: [
          Text(
            "© 2025 WÂNRITÊYO",
            style: TextStyle(
              color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade500,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Tous droits réservés",
            style: TextStyle(
              color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade500,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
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

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.construction_rounded, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                "$feature - Bientôt disponible",
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.orange.shade700,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void _sendEmail(BuildContext context) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: AboutPage.contactEmail,
      query: 'subject=${Uri.encodeComponent('Feedback WÂNRITÊYO')}'
          '&body=${Uri.encodeComponent('Bonjour,\n\nJe souhaite partager un retour sur l\'application :\n\n')}',
    );

    try {
      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri, mode: LaunchMode.externalApplication);
      } else {
        _showSnackbar1(
          context,
          message: "Impossible d'ouvrir l'application email",
          isError: true,
        );
      }
    } catch (_) {
      _showSnackbar1(
        context,
        message: "Une erreur est survenue",
        isError: true,
      );
    }
  }

  void _openPrivacyPolicy(BuildContext context) async {
    final hasInternet = await NetworkUtils.hasInternet();

    if (!hasInternet) {
      _showSnackbar1(
        context,
        message: "Veuillez activer votre connexion internet",
        isError: true,
        duration: 3,
      );
      return;
    }

  Get.to(() =>  PrivacyPolicyPage());
  }

  void _showSnackbar1(
    BuildContext context, {
    required String message,
    bool isError = false,
    int duration = 2,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isError ? Icons.error_outline_rounded : Icons.info_outline_rounded,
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
        backgroundColor: isError ? Colors.red.shade700 : primaryColor,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        duration: Duration(seconds: duration),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}

// ============================================================
// WIDGET CARTE D'INFORMATION
// ============================================================
class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isDarkMode;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: isDarkMode
              ? Colors.grey.shade800.withOpacity(0.3)
              : Colors.grey.shade200.withOpacity(0.5),
          width: 1,
        ),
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
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDarkMode ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// WIDGET TILE D'ACTION
// ============================================================
class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isDarkMode;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isDarkMode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDarkMode ? 0.2 : 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: isDarkMode
                ? Colors.grey.shade800.withOpacity(0.3)
                : Colors.grey.shade200.withOpacity(0.5),
            width: 1,
          ),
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
                      color: isDarkMode ? Colors.white : Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: primaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.chevron_right_rounded,
                color: primaryColor,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
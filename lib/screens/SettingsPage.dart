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
        "🍽️ Découvrez WANRI, l'application de recettes béninoises !\n"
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

    Get.to(() => PrivacyPolicyPage());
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
    void toggleTheme() {
      themeProvider.toggleTheme();
      controller.toggleTheme(!isDarkMode);
    }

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
              title: "Mode sombre",
              isDarkMode: isDarkMode,
              onTap: toggleTheme,
              switchValue: isDarkMode,
              onChanged: (_) => toggleTheme(),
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
              title: "À propos de WANRI",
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
                  Text(
                    "WANRI",
                    style: TextStyle(
                      color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade700,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Version $_appVersion · © ${DateTime.now().year}",
                    style: TextStyle(
                      color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade500,
                      fontSize: 11,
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
    final subject = "Feedback WANRI";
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
  final bool? switchValue;
  final ValueChanged<bool>? onChanged;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.onTap,
    required this.isDarkMode,
    this.switchValue,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
          color: isDarkMode
                ? Colors.grey.shade800
                : Colors.grey.shade200,
          ),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(8),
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
                if (onChanged != null)
                  Switch(
                    value: switchValue ?? false,
                    onChanged: onChanged,
                  )
                else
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
// import 'package:flutter/material.dart';
// import 'package:webview_flutter/webview_flutter.dart';
// import 'package:provider/provider.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/screens/constants.dart';

// class PrivacyPolicyPage extends StatefulWidget {
//   const PrivacyPolicyPage({super.key});

//   @override
//   State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
// }

// class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
//   late final WebViewController _controller;
//   bool isLoading = true;

//   final String privacyUrl = "https://wanriteyo.netlify.app/privacy_policy";
//   @override
//   void initState() {
//     super.initState();

//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setBackgroundColor(Colors.transparent)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onPageFinished: (_) {
//             setState(() => isLoading = false);
//           },
//         ),
//       )
//       ..loadRequest(Uri.parse(privacyUrl));
//   }

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final isDarkMode = themeProvider.themeMode == ThemeMode.dark;

//     return Scaffold(
//       backgroundColor: isDarkMode ? Colors.black : Colors.white,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.transparent,
//         iconTheme: IconThemeData(
//           color: isDarkMode ? Colors.white : primaryColor,
//         ),
//         title: Text(
//           "Politique de confidentialité",
//           style: TextStyle(
//             color: isDarkMode ? Colors.white : primaryColor,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: Stack(
//         children: [
//           WebViewWidget(controller: _controller),

//           // 🔄 Loader élégant
//           if (isLoading)
//             Center(
//               child: CircularProgressIndicator(
//                 color: primaryColor,
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/utils/network_utils.dart';

class PrivacyPolicyPage extends StatefulWidget {
  const PrivacyPolicyPage({super.key});

  @override
  State<PrivacyPolicyPage> createState() => _PrivacyPolicyPageState();
}

class _PrivacyPolicyPageState extends State<PrivacyPolicyPage> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _hasError = false;
  bool _isConnected = true;

  final String privacyUrl = "https://wanriteyo.netlify.app/privacy_policy";

  @override
  void initState() {
    super.initState();
    _checkInternetAndLoad();
  }

  // ============================================================
  // VÉRIFICATION INTERNET + CHARGEMENT
  // ============================================================
  Future<void> _checkInternetAndLoad() async {
    _isConnected = await NetworkUtils.hasInternet();

    if (!_isConnected) {
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
      return;
    }

    _initWebView();
  }

  void _initWebView() {
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (_) {
            if (mounted) {
              setState(() => _isLoading = false);
            }
          },
          onWebResourceError: (error) {
            if (mounted) {
              setState(() {
                _isLoading = false;
                _hasError = true;
              });
            }
          },
          onHttpError: (error) {
            if (mounted) {
              setState(() {
                _isLoading = false;
                _hasError = true;
              });
            }
          },
        ),
      )
      ..loadRequest(Uri.parse(privacyUrl));
  }

  // ============================================================
  // RELOAD
  // ============================================================
  Future<void> _reload() async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    final hasInternet = await NetworkUtils.hasInternet();
    if (!hasInternet) {
      setState(() {
        _isLoading = false;
        _hasError = true;
        _isConnected = false;
      });
      return;
    }

    _isConnected = true;
    _controller.reload();
  }

  // ============================================================
  // BUILD
  // ============================================================
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      appBar: _buildAppBar(isDarkMode),
      body: _buildBody(isDarkMode),
    );
  }

  // ============================================================
  // APP BAR
  // ============================================================
  PreferredSizeWidget _buildAppBar(bool isDarkMode) {
    return AppBar(
      elevation: 0,
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      leading: IconButton(
        icon: Icon(
          Icons.arrow_back_rounded,
          color: isDarkMode ? Colors.white : Colors.black87,
        ),
        onPressed: () => Navigator.pop(context),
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
              Icons.privacy_tip_rounded,
              color: primaryColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "Politique de confidentialité",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : primaryColor,
            ),
          ),
        ],
      ),
      centerTitle: false,
      actions: [
        // 🔹 Bouton rafraîchir
        IconButton(
          icon: Icon(
            Icons.refresh_rounded,
            color: isDarkMode ? Colors.white : Colors.black87,
          ),
          onPressed: _reload,
          tooltip: "Rafraîchir",
        ),
      ],
    );
  }

  // ============================================================
  // BODY
  // ============================================================
  Widget _buildBody(bool isDarkMode) {
    // 🔹 Pas de connexion Internet
    if (!_isConnected && _hasError) {
      return _buildErrorState(
        isDarkMode: isDarkMode,
        icon: Icons.wifi_off_rounded,
        title: "Pas de connexion Internet",
        message: "Veuillez activer votre connexion pour consulter la politique.",
      );
    }

    // 🔹 Erreur de chargement
    if (_hasError) {
      return _buildErrorState(
        isDarkMode: isDarkMode,
        icon: Icons.error_outline_rounded,
        title: "Impossible de charger",
        message: "Une erreur est survenue lors du chargement.",
      );
    }

    // 🔹 WebView
    return Stack(
      children: [
        WebViewWidget(controller: _controller),
        // 🔹 Loader
        if (_isLoading)
          Container(
            color: isDarkMode ? Colors.black : Colors.white,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(
                    color: primaryColor,
                    strokeWidth: 3,
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Chargement...",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  // ============================================================
  // ÉTAT D'ERREUR
  // ============================================================
  Widget _buildErrorState({
    required bool isDarkMode,
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 🔹 Bouton Réessayer
                ElevatedButton.icon(
                  onPressed: _reload,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text("Réessayer"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // 🔹 Bouton Retour
                OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text("Retour"),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primaryColor,
                    side: BorderSide(
                      color: primaryColor.withOpacity(0.5),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
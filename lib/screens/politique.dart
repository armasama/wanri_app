import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wanriteyo/screens/constants.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  final String privacyUrl = "https://wanriteyo.netlify.app/privacy_policy";

  Future<void> _openPrivacyPolicy(BuildContext context) async {
    final Uri url = Uri.parse(privacyUrl);
    
    // C'est ici que la magie opère : on utilise le mode inAppBrowserView
    if (await canLaunchUrl(url)) {
      await launchUrl(
        url,
        mode: LaunchMode.inAppBrowserView, // <-- Le mode clé
      );
    } else {
      // Gérer l'erreur si le lancement échoue
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Impossible d'ouvrir la politique de confidentialité."),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    // ... Votre build existant ...
    // Remplacez le corps de la page par un bouton qui appelle _openPrivacyPolicy
    return Scaffold(
      appBar: AppBar(title: const Text("Politique de confidentialité")),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _openPrivacyPolicy(context),
          child: const Text("Lire la politique de confidentialité"),
        ),
      ),
    );
  }
}
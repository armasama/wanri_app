// // ignore_for_file: deprecated_member_use

// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
// import 'package:provider/provider.dart';
// import 'package:wanriteyo/providers/theme_provider.dart';
// import 'package:wanriteyo/controllers/HomeController.dart';
// import 'package:wanriteyo/screens/constants.dart';
// import 'package:wanriteyo/screens/homepage.dart';
// import 'package:wanriteyo/screens/favoritepage.dart';
// import 'package:wanriteyo/screens/SettingsPage.dart';

// class TabPages extends StatelessWidget {
//   TabPages({super.key});

//   final PersistentTabController _controller =
//       PersistentTabController(initialIndex: 0);
//   final HomeController homeController = Get.find<HomeController>();

//   @override
//   Widget build(BuildContext context) {
//     final themeProvider = context.watch<ThemeProvider>();
//     final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

//     return Scaffold(
//       backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
//       body: SafeArea(
//         child: Stack(
//           children: [
//             /// 🔹 CONTENU PRINCIPAL
//             PersistentTabView(
//               context,
//               controller: _controller,
//               screens: _screens(),
//               items: _navItems(isDarkMode),
//               confineToSafeArea: true,
//               resizeToAvoidBottomInset: true,
//               hideNavigationBarWhenKeyboardAppears: true,
//               backgroundColor:
//                   isDarkMode ? const Color(0xFF121212) : Colors.white,
//               margin: const EdgeInsets.fromLTRB(16, 72, 16, 16),
//               decoration: NavBarDecoration(
//                 borderRadius: BorderRadius.circular(26),
//                 colorBehindNavBar:
//                     isDarkMode ? const Color(0xFF121212) : Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.15),
//                     blurRadius: 18,
//                     offset: const Offset(0, 8),
//                   ),
//                 ],
//               ),
//               navBarStyle: NavBarStyle.style12,
//               animationSettings: const NavBarAnimationSettings(
//                 navBarItemAnimation: ItemAnimationSettings(
//                   duration: Duration(milliseconds: 250),
//                   curve: Curves.easeOut,
//                 ),
//                 screenTransitionAnimation: ScreenTransitionAnimationSettings(
//                   animateTabTransition: true,
//                   duration: Duration(milliseconds: 250),
//                   curve: Curves.easeOutCubic,
//                 ),
//               ),
//             ),

//             /// 🔹 HEADER FLOTTANT
//             Positioned(
//               top: 8,
//               left: 16,
//               right: 16,
//               child: _FloatingHeader(
//                 isDarkMode: isDarkMode,
//                 onToggleTheme: themeProvider.toggleTheme,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// 🔹 SCREENS
//   List<Widget> _screens() {
//     return [
//       HomePage(),
//       FavoritePage(),
//       SettingsPage(),
//     ];
//   }

//   /// 🔹 NAV BAR ITEMS
//   List<PersistentBottomNavBarItem> _navItems(bool isDarkMode) {
//     return [
//       /// 🏠 HOME
//       PersistentBottomNavBarItem(
//         icon: const Icon(CupertinoIcons.house_fill),
//         activeColorPrimary: primaryColor,
//         inactiveColorPrimary: isDarkMode ? Colors.grey.shade500 : Colors.grey,
//       ),

//       /// ❤️ FAVORIS AVEC BADGE
//       PersistentBottomNavBarItem(
//         icon: Obx(() {
//           final int count = homeController.myFavorites.length;

//           return Stack(
//             clipBehavior: Clip.none,
//             children: [
//               const Icon(
//                 Icons.favorite_rounded,
//                 size: 46,
//               ),
//               if (count > 0)
//                 Positioned(
//                   top: -1,
//                   right: -6,
//                   child: Container(
//                     padding: const EdgeInsets.all(4),
//                     constraints: const BoxConstraints(
//                       minWidth: 18,
//                       minHeight: 18,
//                     ),
//                     decoration: const BoxDecoration(
//                       color: Colors.red,
//                       shape: BoxShape.circle,
//                     ),
//                     child: Text(
//                       count.toString(),
//                       textAlign: TextAlign.center,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 10,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),
//             ],
//           );
//         }),
//         activeColorPrimary: primaryColor,
//         inactiveColorPrimary: isDarkMode ? Colors.grey.shade500 : Colors.grey,
//       ),

//       /// ⚙️ SETTINGS
//       PersistentBottomNavBarItem(
//         icon: const Icon(Icons.settings_rounded),
//         activeColorPrimary: primaryColor,
//         inactiveColorPrimary: isDarkMode ? Colors.grey.shade500 : Colors.grey,
//       ),
//     ];
//   }
// }

// /// 🔹 HEADER FLOTTANT MODERNE
// class _FloatingHeader extends StatelessWidget {
//   final bool isDarkMode;
//   final VoidCallback onToggleTheme;

//   const _FloatingHeader({
//     required this.isDarkMode,
//     required this.onToggleTheme,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       decoration: BoxDecoration(
//         color: isDarkMode
//             ? Colors.black.withOpacity(0.65)
//             : Colors.white.withOpacity(0.9),
//         borderRadius: BorderRadius.circular(22),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.12),
//             blurRadius: 14,
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           /// 🏷️ LOGO / TITRE
//           Text(
//             'WÂNRITÊYO',
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               letterSpacing: 1,
//               color: isDarkMode ? Colors.white : primaryColor,
//             ),
//           ),

//           /// 🌙 DARK MODE
//           Row(
//             children: [
//               Icon(
//                 isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
//                 color: isDarkMode ? Colors.amber : Colors.black,
//               ),
//               Switch(
//                 value: isDarkMode,
//                 onChanged: (_) => onToggleTheme(),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }


// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/controllers/HomeController.dart';
import 'package:wanriteyo/models/recipeModel.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/screens/homepage.dart';
import 'package:wanriteyo/screens/favoritepage.dart';
import 'package:wanriteyo/screens/SettingsPage.dart';

class TabPages extends StatelessWidget {
   TabPages({super.key});

  // 🔹 Contrôleur GetX
  final HomeController homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();
    final bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    final PersistentTabController controller =
        PersistentTabController(initialIndex: 0);

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            /// 🔹 CONTENU PRINCIPAL
            PersistentTabView(
              context,
              controller: controller,
              screens: _screens(),
              items: _navItems(isDarkMode),
              confineToSafeArea: true,
              resizeToAvoidBottomInset: true,
              hideNavigationBarWhenKeyboardAppears: true,
              backgroundColor:
                  isDarkMode ? const Color(0xFF121212) : Colors.white,
              margin: const EdgeInsets.fromLTRB(16, 80, 16, 16),
              decoration: NavBarDecoration(
                borderRadius: BorderRadius.circular(26),
                colorBehindNavBar:
                    isDarkMode ? const Color(0xFF121212) : Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              navBarStyle: NavBarStyle.style12,
              animationSettings: const NavBarAnimationSettings(
                navBarItemAnimation: ItemAnimationSettings(
                  duration: Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                ),
                screenTransitionAnimation: ScreenTransitionAnimationSettings(
                  animateTabTransition: true,
                  duration: Duration(milliseconds: 250),
                  curve: Curves.easeOutCubic,
                ),
              ),
            ),

            /// 🔹 HEADER FLOTTANT
            Positioned(
              top: 8,
              left: 16,
              right: 16,
              child: _FloatingHeader(
                isDarkMode: isDarkMode,
                onToggleTheme: themeProvider.toggleTheme,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 SCREENS
  List<Widget> _screens() {
    return [
       HomePage(),
       FavoritePage(),
       SettingsPage(),
    ];
  }

  /// 🔹 NAV BAR ITEMS
  List<PersistentBottomNavBarItem> _navItems(bool isDarkMode) {
    return [
      /// 🏠 HOME
      PersistentBottomNavBarItem(
        icon: const Icon(CupertinoIcons.house_fill),
        title: "Accueil",
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: isDarkMode ? Colors.grey.shade500 : Colors.grey,
      ),

      /// ❤️ FAVORIS AVEC BADGE (CORRIGÉ)
      PersistentBottomNavBarItem(
        icon: _FavoriteBadge(
          favorites: homeController.myFavorites,
          isDarkMode: isDarkMode,
        ),
        title: "Favoris",
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: isDarkMode ? Colors.grey.shade500 : Colors.grey,
      ),

      /// ⚙️ SETTINGS
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.settings_rounded),
        title: "Paramètres",
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: isDarkMode ? Colors.grey.shade500 : Colors.grey,
      ),
    ];
  }
}

/// 🔹 WIDGET BADGE POUR FAVORIS (GetX)
class _FavoriteBadge extends StatelessWidget {
  final RxList<Recette> favorites;
  final bool isDarkMode;

  const _FavoriteBadge({
    required this.favorites,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final int count = favorites.length;

      return Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(
            Icons.favorite_rounded,
            size: 28,
            color: count > 0 ? Colors.red.shade400 : null,
          ),
          if (count > 0)
            Positioned(
              top: -4,
              right: -6,
              child: Container(
                padding: const EdgeInsets.all(4),
                constraints: const BoxConstraints(
                  minWidth: 18,
                  minHeight: 18,
                ),
                decoration: BoxDecoration(
                  color: Colors.red.shade600,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isDarkMode ? const Color(0xFF121212) : Colors.white,
                    width: 2,
                  ),
                ),
                child: Text(
                  count > 9 ? '9+' : count.toString(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }
}

/// 🔹 HEADER FLOTTANT MODERNE
class _FloatingHeader extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const _FloatingHeader({
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.black.withOpacity(0.7)
            : Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDarkMode
              ? Colors.white.withOpacity(0.08)
              : Colors.black.withOpacity(0.05),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// 🏷️ LOGO / TITRE
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [primaryColor, thirdColor],
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.restaurant_menu_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Text(
                'WÂNRITÊYO',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                  color: isDarkMode ? Colors.white : primaryColor,
                ),
              ),
            ],
          ),

          /// 🌙 DARK MODE
          Row(
            children: [
              Icon(
                isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                color: isDarkMode ? Colors.amber.shade400 : Colors.orange.shade700,
                size: 20,
              ),
              const SizedBox(width: 4),
              Switch(
                value: isDarkMode,
                onChanged: (_) => onToggleTheme(),
                activeColor: primaryColor,
                inactiveThumbColor: Colors.grey.shade400,
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
               // visualDensity: VisualDensity.compact,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
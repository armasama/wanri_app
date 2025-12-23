import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/config/theme_provider.dart';
import 'package:wanriteyo/providers/favorite.dart';
import 'package:wanriteyo/screens/SettingsPage.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/screens/favoritepage.dart';
import 'package:wanriteyo/screens/homepage.dart';

class TabPages extends StatelessWidget {
  TabPages({super.key});

  final PersistentTabController _controller =
      PersistentTabController(initialIndex: 0);

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDarkMode = themeProvider.themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.black : Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            /// 🔹 CONTENU PRINCIPAL
            PersistentTabView(
              context,
              controller: _controller,
              screens: _buildScreens(),
              items: _navBarsItems(isDarkMode),
              onItemSelected: (index) {
                debugPrint("Tab sélectionné : $index");
              },
              confineToSafeArea: true,
              hideNavigationBarWhenKeyboardAppears: true,
              resizeToAvoidBottomInset: true,
              backgroundColor:
                  isDarkMode ? const Color(0xFF121212) : Colors.white,
              margin: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              decoration: NavBarDecoration(
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
                colorBehindNavBar: isDarkMode ? Colors.black : Colors.white,
              ),
              animationSettings: const NavBarAnimationSettings(
                navBarItemAnimation: ItemAnimationSettings(
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeOutBack,
                ),
                screenTransitionAnimation: ScreenTransitionAnimationSettings(
                  animateTabTransition: true,
                  duration: Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                ),
              ),
              navBarStyle: NavBarStyle.style12,
            ),

            /// ➕ BOUTON CENTRAL FLOTTANT
            // Positioned(
            //   bottom: 92,
            //   left: MediaQuery.of(context).size.width / 2 - 30,
            //   child: FloatingActionButton(
            //     elevation: 10,
            //     backgroundColor: primaryColor,
            //     onPressed: () {
            //       Get.toNamed('/addRecipe');
            //     },
            //     child: const Icon(Icons.add, size: 30),
            //   ),
            // ),

            /// 🌙 HEADER FLOTTANT (DARK MODE)
            Positioned(
              top: 8,
              left: 16,
              right: 16,
              child: _ModernHeader(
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
  List<Widget> _buildScreens() {
    return [
      HomePage(),
      FavoritePage(),
      SettingsPage(),
    ];
  }

  /// 🔹 NAV BAR ITEMS
  List<PersistentBottomNavBarItem> _navBarsItems(bool isDarkMode) {
    return [
      /// 🏠 HOME
      PersistentBottomNavBarItem(
        icon: const Icon(CupertinoIcons.house_fill),
        iconSize: 26,
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: isDarkMode ? Colors.grey.shade500 : Colors.grey,
      ),

      /// ❤️ FAVORIS AVEC BADGE
      PersistentBottomNavBarItem(
        icon: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.favorite_rounded, size: 36),
            Positioned(
              top: -4,
              right: -6,
              child: Consumer<FavoriteProvider>(
                builder: (_, fav, __) {
                  if (fav.count == 0) return const SizedBox();
                  return Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      fav.count.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: isDarkMode ? Colors.grey.shade500 : Colors.grey,
      ),

      /// ⚙️ SETTINGS
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.settings_rounded),
        iconSize: 26,
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: isDarkMode ? Colors.grey.shade500 : Colors.grey,
      ),
    ];
  }
}

/// 🔹 HEADER MODERNE
class _ModernHeader extends StatelessWidget {
  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  const _ModernHeader({
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isDarkMode
            ? Colors.black.withOpacity(0.6)
            : Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 12,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'WÂNRITÊYO',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.white : primaryColor,
            ),
          ),
          Row(
            children: [
              Icon(
                Icons.brightness_3,
                color: isDarkMode ? Colors.yellow : Colors.black,
              ),
              Switch(
                value: isDarkMode,
                onChanged: (_) => onToggleTheme(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

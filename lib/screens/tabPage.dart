import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/config/theme_provider.dart';
import 'package:wanriteyo/screens/SettingsPage.dart';
import 'package:wanriteyo/screens/constants.dart';
import 'package:wanriteyo/screens/favoritepage.dart';
import 'package:wanriteyo/screens/homepage.dart';

class TabPages extends StatelessWidget {
  

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.themeMode == ThemeMode.dark;
    PersistentTabController _controller;

    _controller = PersistentTabController(initialIndex: 0);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Get.to(() => SettingsPage());
            },
            icon: Icon(Icons.settings),
            iconSize: 35,
            color: primaryColor,
          ),
           Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Row(
              children: [
                // Icône de la lune qui change de couleur selon le thème
                Icon(
                  Icons.brightness_3, // Lune
                  color: isDarkMode
                      ? Colors.yellow
                      : Colors
                          .black, // Jaune en mode sombre, noir en mode clair
                ),
                Switch(
                  value: isDarkMode,
                  onChanged: (bool value) {
                    themeProvider
                        .toggleTheme(); // Vous pouvez appeler la fonction qui change le thème ici
                  },
                ),
              ],
            ),
          ),
        ],
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {},
          iconSize: 35,
          color: primaryColor,
        ),
        title: Text(
            'WÂNRITÊYO',
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color:
                    isDarkMode ? Colors.white : primaryColor,
                fontSize: 28),
          ),
        
      ),
      body: PersistentTabView(
        context,
        controller: _controller,
        screens: _buildScreens(),
        items: _navBarsItems(),
        confineToSafeArea: true,
        backgroundColor: isDarkMode
                      ? Colors.black
                      : Colors.white, // Default is Colors.white.
        handleAndroidBackButtonPress: true, // Default is true.
        resizeToAvoidBottomInset:
            true, // This needs to be true if you want to move up the screen when keyboard appears. Default is true.
        stateManagement: true, // Default is true.
        hideNavigationBarWhenKeyboardAppears:true,
         // Recommended to set 'resizeToAvoidBottomInset' as true while using this argument. Default is true.
        decoration: NavBarDecoration(
          borderRadius: BorderRadius.circular(10.0),
          colorBehindNavBar: isDarkMode
                      ? Colors.black
                      : Colors.white,
        ),
        popBehaviorOnSelectedNavBarItemPress:PopBehavior.all,
      //  popAllScreensOnTapOfSelectedTab: true,
      //  popActionScreens: PopActionScreensType.all,
     
        animationSettings:NavBarAnimationSettings(
           navBarItemAnimation: ItemAnimationSettings(
              // Navigation Bar's items animation properties.
              duration: Duration(milliseconds: 200),
              curve: Curves.ease,
            ),
             screenTransitionAnimation: const ScreenTransitionAnimationSettings(
          // Screen transition animation on change of selected tab.
          animateTabTransition: true,
          curve: Curves.ease,
          duration: Duration(milliseconds: 200),
        ),
        ),
       
        navBarStyle: NavBarStyle
            .neumorphic, // Choose the nav bar style with this property.
      ),
    );
  }

  List<Widget> _buildScreens() {
    return [HomePage(), FavoritePage(), SettingsPage()];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(CupertinoIcons.home),
        title: ("Accueil"),
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: CupertinoColors.systemGrey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.favorite_outline),
        title: ("Favoris"),
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: CupertinoColors.systemGrey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.settings),
        title: ("Paramètres"),
        activeColorPrimary: primaryColor,
        inactiveColorPrimary: CupertinoColors.systemGrey,
      ),
    ];
  }
}

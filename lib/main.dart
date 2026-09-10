import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:wanriteyo/providers/theme_provider.dart';
import 'package:wanriteyo/controllers/myTrans.dart';
import 'package:wanriteyo/screens/about.dart';
import 'package:wanriteyo/screens/allRecipes.dart';
import 'package:wanriteyo/screens/homepage.dart';
import 'package:wanriteyo/screens/intro.dart';
import 'package:wanriteyo/screens/quickrecipes.dart';
import 'package:wanriteyo/screens/recipepage.dart';
import 'package:wanriteyo/screens/showCategories.dart';
import 'package:wanriteyo/screens/splashScreen.dart';
import 'package:wanriteyo/screens/tabPage.dart';
import 'package:wanriteyo/screens/type_menu.dart';
import 'package:wanriteyo/services/bindings.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await MobileAds.instance.initialize();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    return GetMaterialApp(
      title: 'WÂNRITÊYO RECIPES APP',
      theme: lightTheme(),
      darkTheme: darkTheme(),
      themeMode: themeProvider.themeMode,
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      initialBinding: myBindings(),
      locale: Locale('fr', 'FR'),
      supportedLocales: [Locale('fr', 'FR'), Locale('en', 'US')],
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      onUnknownRoute: (settings) {
        return GetPageRoute(
          page: () => HomePage(),
        );
      },
      getPages: [
        GetPage(
          name: '/splash',
          page: () => SplashScreen(),
        ),
        GetPage(
          name: '/intro',
          page: () => IntroView(),
        ),
        GetPage(
          name: '/',
          page: () => TabPages(),
        ),
        GetPage(
          name: '/home',
          page: () => HomePage(),
        ),
        GetPage(
          name: '/recipepage',
          page: () => RecipePage(),
        ),
        GetPage(
          name: '/allcategories',
          page: () => AllCategories(),
        ),
        GetPage(
          name: '/searchCategory',
          page: () => RecettesParCategorie(),
        ),
        GetPage(
          name: "/allrecipes",
          page: () => AllRecipesPage(),
        ),
        GetPage(
          name: "/quickrecipes",
          page: () => QuickRecipesPage(),
        ),
        GetPage(
          name: "/about",
          page: () => AboutPage(),
        ),
      ],
    );
  }

  ThemeData lightTheme() {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white,
      colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green, brightness: Brightness.light),
      useMaterial3: true,
    );
  }

  ThemeData darkTheme() {
    return ThemeData(
      scaffoldBackgroundColor: Colors.black,
      colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green, brightness: Brightness.dark),
      useMaterial3: true,
    );
  }
}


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

void main() {
 
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: MyApp(),
    ),
  );

  WidgetsFlutterBinding.ensureInitialized();
  MobileAds.instance.initialize();
  GetStorage.init();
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
  debugPrint('Unknown route: ${settings.name}');
  return MaterialPageRoute(builder: (_) => HomePage());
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

// final ThemeData myTheme = ThemeData(
//   fontFamily: 'Roboto',
//   textTheme: const TextTheme(
//     displayLarge: TextStyle(
//         fontSize: 24, fontWeight: FontWeight.bold, color: primaryColor),
//     displayMedium: TextStyle(
//         fontSize: 22, fontWeight: FontWeight.bold, color: primaryColor),
//     displaySmall: TextStyle(
//         fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor),
//     headlineMedium: TextStyle(
//         fontSize: 18, fontWeight: FontWeight.bold, color: primaryColor),
//     titleMedium: TextStyle(
//         fontSize: 16, fontWeight: FontWeight.normal, color: primaryColor),
//     bodyLarge: TextStyle(
//         fontSize: 14, fontWeight: FontWeight.normal, color: primaryColor),
//     bodyMedium: TextStyle(
//         fontSize: 12, fontWeight: FontWeight.normal, color: primaryColor),
//     bodySmall: TextStyle(
//         fontSize: 10, fontWeight: FontWeight.normal, color: primaryColor),
//   ),
//   buttonTheme: const ButtonThemeData(
//     buttonColor: primaryColor,
//     textTheme: ButtonTextTheme.primary,
//   ),
// );

// final ThemeData myThemeDark = ThemeData(
//   brightness: Brightness.dark,
//   fontFamily: 'Roboto',
//   textTheme: const TextTheme(
//     displayLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//     displayMedium: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//     displaySmall: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//     headlineMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//     titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.normal),
//     bodyLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
//     bodyMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
//     bodySmall: TextStyle(fontSize: 10, fontWeight: FontWeight.normal),
//   ),
//   buttonTheme: const ButtonThemeData(
//     buttonColor: Colors.blue,
//     textTheme: ButtonTextTheme.primary,
//   ),
// );
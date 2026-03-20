import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

import 'core/config/config.dart';
import 'core/localization/app_translations.dart';
import 'core/localization/language_provider.dart';
import 'features/cart/cart_provider.dart';
import 'features/history/order_provider.dart';
import 'features/history/history_screen.dart';
import 'features/restaurant_layout/floor_plan_screen.dart';
import 'features/register/pos_register_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => OrderProvider()),
        ChangeNotifierProvider(create: (context) => LanguageProvider()),
      ],
      child: const PerfectPOSApp(),
    ),
  );
}

class PerfectPOSApp extends StatelessWidget {
  const PerfectPOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    final langProvider = Provider.of<LanguageProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConfig.storeName,
      locale: Locale(langProvider.currentLanguage),
      supportedLocales: const [
        Locale('en', ''),
        Locale('fr', ''),
        Locale('ar', ''),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CoreEngineScreen(),
    );
  }
}

class CoreEngineScreen extends StatefulWidget {
  const CoreEngineScreen({super.key});

  @override
  State<CoreEngineScreen> createState() => _CoreEngineScreenState();
}

class _CoreEngineScreenState extends State<CoreEngineScreen> {
  int currentScreenIndex = 0;

  @override
  Widget build(BuildContext context) {
    final currentLang = Provider.of<LanguageProvider>(context).currentLanguage;
    final dictionary = AppTranslations.getTranslations(currentLang);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(currentScreenIndex == 0
            ? (dictionary['app_name'] ?? AppConfig.storeName)
            : (dictionary['order_history'] ?? 'Order History')),

        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.language),
            tooltip: 'Change Language',
            onSelected: (String languageCode) {
              Provider.of<LanguageProvider>(context, listen: false).changeLanguage(languageCode);
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(value: 'en', child: Text('English')),
              const PopupMenuItem<String>(value: 'fr', child: Text('Français')),
              const PopupMenuItem<String>(value: 'ar', child: Text('العربية')),
            ],
          ),
          const SizedBox(width: 16),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.blue),
              child: Text(AppConfig.storeName, style: const TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: const Icon(Icons.point_of_sale),
              title: Text(dictionary['register'] ?? 'Register'),
              onTap: () {
                setState(() => currentScreenIndex = 0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: Text(dictionary['order_history'] ?? 'Order History'),
              onTap: () {
                setState(() => currentScreenIndex = 1);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      // SO CLEAN! It just checks the config and loads the correct screen.
      body: currentScreenIndex == 0
          ? (AppConfig.currentSystem == BusinessType.restaurant
          ? const FloorPlanScreen()
          : const PosRegisterScreen())
          : const HistoryScreen(),
    );
  }
}
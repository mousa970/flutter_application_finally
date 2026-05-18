import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/main_screen.dart';
import 'package:flutter_application_1/intro_screen.dart';
import 'launch_screen.dart';
import 'auth/login_screen.dart';
import 'auth/SignupFullScreen.dart';
import 'theme_provider.dart';
import 'language_provider.dart';
import 'app_theme.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
      ],
      child: const ChemARApp(),
    ),
  );
}

class ChemARApp extends StatelessWidget {
  const ChemARApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final languageProvider = Provider.of<LanguageProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ChemAR',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      locale: languageProvider.appLocale,
      supportedLocales: const [
        Locale('en', ''),
        Locale('ar', ''),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const IntroScreen(),
      routes: {
        '/launch': (context) => const LaunchScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupFullScreen(),
        '/home': (context) => const MainScreen(),
      },
    );
  }
}

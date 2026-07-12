import 'dart:ui' show TextDirection;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:provider/provider.dart';
import 'auth/firebase_auth/firebase_user_provider.dart';
import 'auth/firebase_auth/auth_util.dart';
import 'backend/firebase/firebase_config.dart';
import 'flutter_flow/flutter_flow_theme.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  usePathUrlStrategy();
  await initFirebase();
  final appState = FFAppState();
  await appState.initializePersistedState();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => appState),
        ChangeNotifierProvider(create: (context) => LocaleProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class LocaleProvider extends ChangeNotifier {
  Locale _locale = const Locale('en', '');
  Locale get locale => _locale;

  void setLocale(Locale locale) {
    if (!['en', 'ar'].contains(locale.languageCode)) return;
    _locale = locale;
    notifyListeners();
  }

  void toggleLanguage() {
    if (_locale.languageCode == 'en') {
      setLocale(const Locale('ar', ''));
    } else {
      setLocale(const Locale('en', ''));
    }
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;
  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;

  String getRoute([RouteMatch? routeMatch]) {
    final RouteMatch lastMatch =
        routeMatch ?? _router.routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : _router.routerDelegate.currentConfiguration;
    return matchList.uri.path;
  }

  List<String> getRouteStack() =>
      _router.routerDelegate.currentConfiguration.matches
          .map((e) => getRoute(e))
          .toList();

  late Stream<BaseAuthUser> userStream;
  final authUserSub = authenticatedUserStream.listen((_) {});

  @override
  void initState() {
    super.initState();
    _appStateNotifier = AppStateNotifier.instance;
    _router = createRouter(_appStateNotifier);
    userStream = insyteFirebaseUserStream()
      ..listen((user) => _appStateNotifier.update(user));
    Future.delayed(const Duration(milliseconds: 1000),
        () => _appStateNotifier.stopShowingSplashImage());
  }

  @override
  void dispose() {
    authUserSub.cancel();
    super.dispose();
  }

  void setThemeMode(ThemeMode mode) => setState(() => _themeMode = mode);

  @override
  Widget build(BuildContext context) {
    final lightTheme = LightModeTheme();
    final darkTheme = DarkModeTheme();

    return Consumer<LocaleProvider>(
      builder: (context, localeProvider, _) {
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Insyte',
          locale: localeProvider.locale,
          builder: (context, child) {
            final isRtl = localeProvider.locale.languageCode == 'ar';
            return Directionality(
              textDirection: isRtl ? TextDirection.rtl : TextDirection.ltr,
              child: child!,
            );
          },
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en', ''),
            Locale('ar', ''),
          ],
          localeResolutionCallback: (locale, supportedLocales) {
            if (locale == null) return const Locale('en', '');
            for (final supported in supportedLocales) {
              if (supported.languageCode == locale.languageCode) {
                return supported;
              }
            }
            return const Locale('en', '');
          },
          theme: ThemeData(
            brightness: Brightness.light,
            useMaterial3: true,
            colorScheme: lightTheme.materialColorScheme,
            scaffoldBackgroundColor: lightTheme.primaryBackground,
            fontFamily: 'Inter',
            appBarTheme: AppBarTheme(
              backgroundColor: lightTheme.primaryBackground,
              foregroundColor: lightTheme.primaryText,
              elevation: 0,
              centerTitle: true,
            ),
            cardTheme: CardThemeData(
              color: lightTheme.secondaryBackground,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            bottomNavigationBarTheme: BottomNavigationBarThemeData(
              backgroundColor: lightTheme.secondaryBackground,
              selectedItemColor: lightTheme.primary,
              unselectedItemColor: lightTheme.secondaryText,
            ),
            chipTheme: ChipThemeData(
              backgroundColor: lightTheme.alternate,
              labelStyle: TextStyle(color: lightTheme.primaryText),
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            dividerTheme: DividerThemeData(
              color: lightTheme.accent3,
              thickness: 1,
            ),
            dialogTheme: DialogThemeData(
              backgroundColor: lightTheme.secondaryBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: lightTheme.alternate,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: lightTheme.primary, width: 2),
              ),
              labelStyle: TextStyle(color: lightTheme.secondaryText),
              hintStyle: TextStyle(color: lightTheme.secondaryText),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: lightTheme.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            floatingActionButtonTheme: FloatingActionButtonThemeData(
              backgroundColor: lightTheme.primary,
              foregroundColor: Colors.white,
            ),
            switchTheme: SwitchThemeData(
              thumbColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) return lightTheme.primary;
                return lightTheme.secondaryText;
              }),
              trackColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) return lightTheme.accent1;
                return lightTheme.accent3;
              }),
            ),
            textTheme: TextTheme(
              displayLarge: lightTheme.displayLarge,
              displayMedium: lightTheme.displayMedium,
              displaySmall: lightTheme.displaySmall,
              headlineLarge: lightTheme.headlineLarge,
              headlineMedium: lightTheme.headlineMedium,
              headlineSmall: lightTheme.headlineSmall,
              titleLarge: lightTheme.titleLarge,
              titleMedium: lightTheme.titleMedium,
              titleSmall: lightTheme.titleSmall,
              labelLarge: lightTheme.labelLarge,
              labelMedium: lightTheme.labelMedium,
              labelSmall: lightTheme.labelSmall,
              bodyLarge: lightTheme.bodyLarge,
              bodyMedium: lightTheme.bodyMedium,
              bodySmall: lightTheme.bodySmall,
            ),
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            useMaterial3: true,
            colorScheme: darkTheme.materialColorScheme,
            scaffoldBackgroundColor: darkTheme.primaryBackground,
            fontFamily: 'Inter',
            appBarTheme: AppBarTheme(
              backgroundColor: darkTheme.primaryBackground,
              foregroundColor: darkTheme.primaryText,
              elevation: 0,
              centerTitle: true,
            ),
            cardTheme: CardThemeData(
              color: darkTheme.secondaryBackground,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            bottomNavigationBarTheme: BottomNavigationBarThemeData(
              backgroundColor: darkTheme.secondaryBackground,
              selectedItemColor: darkTheme.primary,
              unselectedItemColor: darkTheme.secondaryText,
            ),
            chipTheme: ChipThemeData(
              backgroundColor: darkTheme.alternate,
              labelStyle: TextStyle(color: darkTheme.primaryText),
              side: BorderSide.none,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            dividerTheme: DividerThemeData(
              color: darkTheme.accent3,
              thickness: 1,
            ),
            dialogTheme: DialogThemeData(
              backgroundColor: darkTheme.secondaryBackground,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            inputDecorationTheme: InputDecorationTheme(
              filled: true,
              fillColor: darkTheme.alternate,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: darkTheme.primary, width: 2),
              ),
              labelStyle: TextStyle(color: darkTheme.secondaryText),
              hintStyle: TextStyle(color: darkTheme.secondaryText),
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
              style: ElevatedButton.styleFrom(
                backgroundColor: darkTheme.primary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            floatingActionButtonTheme: FloatingActionButtonThemeData(
              backgroundColor: darkTheme.primary,
              foregroundColor: Colors.white,
            ),
            switchTheme: SwitchThemeData(
              thumbColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) return darkTheme.primary;
                return darkTheme.secondaryText;
              }),
              trackColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) return darkTheme.accent1;
                return darkTheme.accent3;
              }),
            ),
            textTheme: TextTheme(
              displayLarge: darkTheme.displayLarge,
              displayMedium: darkTheme.displayMedium,
              displaySmall: darkTheme.displaySmall,
              headlineLarge: darkTheme.headlineLarge,
              headlineMedium: darkTheme.headlineMedium,
              headlineSmall: darkTheme.headlineSmall,
              titleLarge: darkTheme.titleLarge,
              titleMedium: darkTheme.titleMedium,
              titleSmall: darkTheme.titleSmall,
              labelLarge: darkTheme.labelLarge,
              labelMedium: darkTheme.labelMedium,
              labelSmall: darkTheme.labelSmall,
              bodyLarge: darkTheme.bodyLarge,
              bodyMedium: darkTheme.bodyMedium,
              bodySmall: darkTheme.bodySmall,
            ),
          ),
          themeMode: _themeMode,
          routerConfig: _router,
        );
      },
    );
  }
}

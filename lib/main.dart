import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'firebase_options.dart';
import 'core/router/app_router.dart';
import 'core/providers.dart';
import 'core/constants/theme.dart';
import 'core/security/secure_storage_service.dart';
import 'core/services/hive_service.dart';
import 'features/settings/controllers/settings_controller.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // Initialise Hive offline cache before ProviderScope so all boxes are ready
  await HiveService.instance.init();
  final savedLocale = await SecureStorageService.loadLocaleFromStorage();
  runApp(ProviderScope(
    child: SurpassApp(initialLocale: Locale(savedLocale)),
  ));
}

class SurpassApp extends ConsumerStatefulWidget {
  final Locale initialLocale;

  const SurpassApp({super.key, required this.initialLocale});

  @override
  ConsumerState<SurpassApp> createState() => _SurpassAppState();
}

class _SurpassAppState extends ConsumerState<SurpassApp> {
  @override
  void initState() {
    super.initState();
    // Set the initial locale from SecureStorage on first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(localeProvider.notifier).state = widget.initialLocale;
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(goRouterProvider);
    final locale = ref.watch(localeProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Surpass',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
      debugShowCheckedModeBanner: false,
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}

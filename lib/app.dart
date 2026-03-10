import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:tarrot_checker/core/theme/app_theme.dart';
import 'package:tarrot_checker/core/localization/app_localizations.dart';
import 'package:tarrot_checker/presentation/viewmodels/settings_viewmodel.dart';
import 'package:tarrot_checker/presentation/screens/home_screen.dart';

/// Root widget for the Tarot Checker app.
class TarotCheckerApp extends StatelessWidget {
  const TarotCheckerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SettingsViewModel>(
      builder: (context, settings, _) {
        return MaterialApp(
          title: 'Tarot Checker',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.darkTheme,
          locale: settings.locale,
          supportedLocales: const [
            Locale('vi'),
            Locale('en'),
          ],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          home: const HomeScreen(),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:tarrot_checker/app.dart';
import 'package:tarrot_checker/data/services/ai_service.dart';
import 'package:tarrot_checker/data/services/gemini_service.dart';
import 'package:tarrot_checker/data/services/groq_service.dart';
import 'package:tarrot_checker/data/repositories/tarot_repository.dart';
import 'package:tarrot_checker/data/repositories/history_repository.dart';
import 'package:tarrot_checker/presentation/viewmodels/tarot_viewmodel.dart';
import 'package:tarrot_checker/presentation/viewmodels/settings_viewmodel.dart';
import 'package:tarrot_checker/presentation/viewmodels/history_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // .env file might not exist yet
  }

  final prefs = await SharedPreferences.getInstance();

  // Initialize both AI services
  final geminiService = GeminiService(apiKey: dotenv.env['GEMINI_API_KEY']);
  final groqService = GroqService(apiKey: dotenv.env['GROQ_API_KEY']);

  final aiServices = <AiProvider, AiService>{
    AiProvider.gemini: geminiService,
    AiProvider.groq: groqService,
  };

  final tarotRepo = TarotRepository();
  final historyRepo = HistoryRepository(prefs);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => SettingsViewModel(prefs),
        ),
        ChangeNotifierProvider(
          create: (_) => TarotViewModel(
            tarotRepo: tarotRepo,
            historyRepo: historyRepo,
            aiServices: aiServices,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => HistoryViewModel(historyRepo),
        ),
      ],
      child: const TarotCheckerApp(),
    ),
  );
}

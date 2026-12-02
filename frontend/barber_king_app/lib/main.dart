import 'dart:async';

import 'package:barber_king_app/core/config/api_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/sentry_config.dart';
import 'core/theme.dart';
import 'routes/app_routes.dart';

void main() async {
  // Asegura la inicialización de los bindings de Flutter antes de llamadas asíncronas
  WidgetsFlutterBinding.ensureInitialized();

  // Detecta si la app corre en dispositivo físico o emulador antes de cargar la interfaz.
  // Si falla o se demora, la app debe arrancar igual.
  try {
    await ApiConfig.initialize().timeout(const Duration(seconds: 2));
  } catch (_) {
    // Se continúa con la URL remota configurada.
  }

  var appIniciada = false;

  void iniciarApp() {
    if (appIniciada) return;
    appIniciada = true;
    runApp(const BarberKingApp());
  }

  // Sentry toma los errores no capturados solo si se pegó un DSN.
  // No puede bloquear el arranque: si tarda o falla, la app se muestra igual.
  unawaited(
    SentryConfig.iniciar(() async {
      iniciarApp();
    }).catchError((Object _) {
      iniciarApp();
    }),
  );

  Timer(const Duration(seconds: 3), iniciarApp);
}

class BarberKingApp extends StatelessWidget {
  const BarberKingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Barber King",
      theme: AppTheme.darkTheme,
      locale: const Locale('es'),
      supportedLocales: const [Locale('es'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}

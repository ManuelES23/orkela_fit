import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:orkela_fit/core/l10n/app_localizations.dart';

import 'router/app_router.dart';
import 'theme/app_theme.dart';

class OrkelaFitApp extends StatefulWidget {
  const OrkelaFitApp({super.key, required this.hasProfile});

  final bool hasProfile;

  @override
  State<OrkelaFitApp> createState() => _OrkelaFitAppState();
}

class _OrkelaFitAppState extends State<OrkelaFitApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = appRouter(hasProfile: widget.hasProfile);
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Orkela Fit',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en'), Locale('es')],
      routerConfig: _router,
    );
  }
}

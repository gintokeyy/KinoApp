import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'kino_router.dart';

class KinoApp extends StatelessWidget {
  const KinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kino',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: AppTheme.darkTheme,
      initialRoute: AllRoutes.landing,
      onGenerateRoute: KinoRouter.onGenerateRoute,
    );
  }
}
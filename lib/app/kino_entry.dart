import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kino/features/auth/presentation/bloc/auth_event.dart';
import 'package:kino/features/auth/presentation/bloc/auth_bloc.dart';
import '../theme/app_theme.dart';
import 'kino_router.dart';

class KinoApp extends StatefulWidget {
  const KinoApp({super.key});

  @override
  State<KinoApp> createState() {
    return KinoAppState();
  }
}

class KinoAppState extends State<KinoApp> {
  late final AppLinks _appLinks;

  @override
  void initState() {
    super.initState();
    _appLinks = AppLinks();
    _listenToDeepLinks();
  }

  void _listenToDeepLinks() {
    _appLinks.uriLinkStream.listen((uri) {
      if (!mounted) return;
      context.read<AuthBloc>().add(AuthCallback(uri));
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kino',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: AppTheme.darkTheme,
      initialRoute: AllRoutes.holder,
      onGenerateRoute: KinoRouter.onGenerateRoute,
    );
  }
} 

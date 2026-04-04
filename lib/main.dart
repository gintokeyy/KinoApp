
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kino/app/kino_entry.dart';
import 'package:kino/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:kino/features/auth/presentation/bloc/auth_event.dart';
import 'package:kino/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);

  await Hive.initFlutter();
  await Hive.openBox('settings');
  await dependancySetUp();

  runApp(BlocProvider<AuthBloc>(
    create: (b) {
      return instance<AuthBloc>()..add(const AuthCheckRequested());
    },
    child: const KinoApp(),
  ));
}

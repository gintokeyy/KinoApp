import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kino/app/kino_router.dart';
import 'package:kino/features/auth/presentation/bloc/auth_state.dart';
import '../presentation/bloc/auth_bloc.dart';
import 'package:kino/theme/app_colors.dart';
import 'package:kino/theme/app_text_style.dart';

class HolderScreen extends StatelessWidget {
  const HolderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          Navigator.pushNamedAndRemoveUntil(
              context, AllRoutes.home, (r) => false);
        }
        if(state is AuthUnauthenticated) {
          Navigator.pushNamedAndRemoveUntil(context, AllRoutes.landing, (r) => false);
        }
      },
      child: const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Text(
            'K  I  N  O',
            style: AppTextStyle.appTitle
          ),
        ),
      ),
    );
  }
}

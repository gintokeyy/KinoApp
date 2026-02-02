import 'package:flutter/material.dart';
import 'package:kino/theme/app_text_style.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 24,),
              Text('Welcome!',
                style: AppTextStyle.headline,
              ),
              const SizedBox(height: 10,),
              Text('Sign in to continue to Kino',
                style: AppTextStyle.bodySecondary,  
              ),
              const SizedBox(
                height: 45,
              ),
              const TextField(
                decoration: InputDecoration(
                  hintText: 'Email',
                ),
              ),
              const SizedBox(height: 16,),
              const TextField(
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Password',
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () {

                }, 
                child: const Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                  child: Text('CONTINUE'),
                ),
              )
            ],
          ),
        )
      ),
    );
  }
}
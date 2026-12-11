
import 'package:flutter/material.dart';

import '../auth/auth_service.dart';
import '../screens/auth_page.dart';
import '../screens/main_page.dart';
import '../theme/app_colors.dart';

class AuthGate extends StatelessWidget {
  AuthGate({super.key});

  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: _authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: AppColors.lime,
              ),
            ),
          );
        }

        if (snapshot.hasData && snapshot.data != null) {
          return const MainPage();
        }

        return const AuthPage();
      },
    );
  }
}

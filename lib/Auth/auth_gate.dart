import 'package:flutter/material.dart';
import 'package:hawkit/Screens/OnBoarding_Screens/onboarding_screen_one.dart';
import 'package:hawkit/Screens/bottomnavbar.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final Stream<AuthState> _authState;

  @override
  void initState() {
    super.initState();
    _authState = Supabase.instance.client.auth.onAuthStateChange;
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: _authState,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final session = Supabase.instance.client.auth.currentSession;

        if (session != null) {
          return const Bottomnavbar();
        } else {
          return const OnboardingScreenOne();
        }
      },
    );
  }
}

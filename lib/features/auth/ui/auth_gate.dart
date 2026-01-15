import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quote_project/features/auth/ui/signup_page.dart';


import '../../quotes/homepage.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_state.dart';
import 'get_started_page.dart';
import 'login_screen.dart';

class AuthView extends StatefulWidget {

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  bool showSignup = false;
  bool showGetStarted = true; // 👈 NEW


  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthenticationState>(
      builder: (context, state) {
        if (state.isAuthenticated) {
          return HomePage();
        }

        /// 1️⃣ Get Started Screen
        if (showGetStarted) {
          return GetStartedScreen(
            onGetStarted: () {
              setState(() {
                showGetStarted = false;
                showSignup = false; // 👈 IMPORTANT
              });
            },
            onLogin: () {
              setState(() {
                showGetStarted = false;
                showSignup = false; // 👈 IMPORTANT
              });
            },
          );
        }

        /// 2️⃣ Signup Screen
        if (showSignup) {
          return SignupScreen(
            onLogin: () => setState(() => showSignup = false),
          );
        }

        /// 3️⃣ Login Screen
        return LoginScreen(
          onSignup: () => setState(() => showSignup = true),
        );
      },
    );

  }
}


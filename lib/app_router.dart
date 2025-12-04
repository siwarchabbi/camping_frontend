import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'views/login_view.dart';
import 'views/register_view.dart';
import 'views/home_view.dart';
import 'viewmodels/auth_viewmodel.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const _StartupDecider());
      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginView());
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterView());
      case '/home':
        return MaterialPageRoute(builder: (_) => const HomeView());
      default:
        return MaterialPageRoute(
            builder: (_) => Scaffold(body: Center(child: Text('No route for ${settings.name}'))));
    }
  }
}

// Decides where to go depending on auth state
class _StartupDecider extends StatelessWidget {
  const _StartupDecider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AuthViewModel>(context);

    if (vm.state == AuthState.busy) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (vm.state == AuthState.authenticated) {
      Future.microtask(() => Navigator.of(context).pushReplacementNamed('/home'));
    } else {
      Future.microtask(() => Navigator.of(context).pushReplacementNamed('/login'));
    }

    return const SizedBox.shrink();
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/auth_viewmodel.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AuthViewModel>(context);

    if (vm.state == AuthState.busy) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await vm.logout();
              Navigator.of(context).pushReplacementNamed('/');
            },
          )
        ],
      ),
      body: Center(
        child: vm.user == null
            ? const Text('No user data')
            : Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Welcome, ${vm.user!.name}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            Text('Email: ${vm.user!.email}'),
          ],
        ),
      ),
    );
  }
}

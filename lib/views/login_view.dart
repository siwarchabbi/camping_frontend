import 'package:campingapp/widgets/%20form_input.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/auth_viewmodel.dart';
import '../widgets/loading_button.dart';
import 'register_view.dart';
import 'home_view.dart';
import '../utils/validators.dart';

class LoginView extends StatefulWidget {
  const LoginView({Key? key}) : super(key: key);

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  String _email = '';
  String _password = '';

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<AuthViewModel>(context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (vm.state == AuthState.authenticated) {
        Navigator.of(context).pushReplacementNamed('/home');
      }
    });

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            if (vm.state == AuthState.error && vm.error != null)
              Text(vm.error!, style: const TextStyle(color: Colors.red)),
            const SizedBox(height: 8),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  FormInput(
                    label: 'Email',
                    hint: 'you@example.com',
                    keyboardType: TextInputType.emailAddress,
                    onSaved: (v) => _email = v!.trim(),
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 12),
                  FormInput(
                    label: 'Password',
                    hint: '******',
                    obscureText: true,
                    onSaved: (v) => _password = v!.trim(),
                    validator: Validators.password,
                  ),
                  const SizedBox(height: 20),
                  LoadingButton(
                    isLoading: vm.state == AuthState.busy,
                    text: 'Login',
                    onPressed: () async {
                      vm.clearError();
                      final form = _formKey.currentState!;
                      if (!form.validate()) return;
                      form.save();
                      final success = await vm.login(_email, _password);
                      if (success) {
                        Navigator.of(context).pushReplacementNamed('/home');
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => Navigator.of(context).pushNamed('/register'),
              child: const Text("Don't have an account? Register"),
            ),
          ],
        ),
      ),
    );
  }
}

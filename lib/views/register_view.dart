import 'package:campingapp/widgets/%20form_input.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/auth_viewmodel.dart';
import '../widgets/loading_button.dart';
import '../utils/validators.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({Key? key}) : super(key: key);

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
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
      appBar: AppBar(title: const Text('Register')),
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
                    label: 'Name',
                    hint: 'Your name',
                    onSaved: (v) => _name = v!.trim(),
                    validator: Validators.nonEmpty,
                  ),
                  const SizedBox(height: 12),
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
                    hint: '6+ chars',
                    obscureText: true,
                    onSaved: (v) => _password = v!.trim(),
                    validator: Validators.password,
                  ),
                  const SizedBox(height: 20),
                  LoadingButton(
                    isLoading: vm.state == AuthState.busy,
                    text: 'Register',
                    onPressed: () async {
                      vm.clearError();
                      final form = _formKey.currentState!;
                      if (!form.validate()) return;
                      form.save();
                      final success = await vm.register(_name, _email, _password);
                      if (success) {
                        Navigator.of(context).pushReplacementNamed('/home');
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

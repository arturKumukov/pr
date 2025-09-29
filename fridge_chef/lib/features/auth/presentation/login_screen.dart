import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:fridge_chef/core/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  bool _loading = false;

  Future<void> _signInEmail() async {
    setState(() => _loading = true);
    try {
      await GetIt.I<AuthService>().signInWithEmail(_email.text.trim(), _password.text.trim());
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Ошибка входа: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _signInGoogle() async {
    setState(() => _loading = true);
    try {
      await GetIt.I<AuthService>().signInWithGoogle();
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Google Sign-In: $e')));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Вход')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
            const SizedBox(height: 8),
            TextField(controller: _password, decoration: const InputDecoration(labelText: 'Пароль'), obscureText: true),
            const SizedBox(height: 16),
            FilledButton(onPressed: _loading ? null : _signInEmail, child: const Text('Войти')),
            const SizedBox(height: 8),
            OutlinedButton(onPressed: _loading ? null : _signInGoogle, child: const Text('Войти через Google')),
          ],
        ),
      ),
    );
  }
}



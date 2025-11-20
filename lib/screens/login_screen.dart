import 'package:flutter/material.dart';
import '../services/services/api_service.dart';
import './profile_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final api = ApiService();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Connexion")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: passwordCtrl, decoration: const InputDecoration(labelText: 'Mot de passe'), obscureText: true),
            const SizedBox(height: 20),
            loading ? const CircularProgressIndicator() : ElevatedButton(
              onPressed: () async {
                setState(() => loading = true);
                final res = await api.login(emailCtrl.text, passwordCtrl.text);
                setState(() => loading = false);
                if (res['token'] != null) {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
                }
              },
              child: const Text("Se connecter"),
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../services/services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final api = ApiService();
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final companyNameCtrl = TextEditingController();
  final cfeCtrl = TextEditingController();
  String accountType = "private";
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Créer un compte")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Nom')),
            TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
            TextField(controller: addressCtrl, decoration: const InputDecoration(labelText: 'Adresse')),
            TextField(controller: passwordCtrl, decoration: const InputDecoration(labelText: 'Mot de passe'), obscureText: true),
            const SizedBox(height: 20),
            DropdownButtonFormField(
              value: accountType,
              items: const [
                DropdownMenuItem(value: 'private', child: Text('Compte privé')),
                DropdownMenuItem(value: 'pro', child: Text('Compte professionnel')),
              ],
              onChanged: (v) => setState(() => accountType = v.toString()),
            ),
            if (accountType == 'pro') ...[
              TextField(controller: companyNameCtrl, decoration: const InputDecoration(labelText: "Nom d'entreprise")),
              TextField(controller: cfeCtrl, decoration: const InputDecoration(labelText: 'Numéro CFE')),
            ],
            const SizedBox(height: 20),
            loading ? const CircularProgressIndicator() : ElevatedButton(
              onPressed: () async {
                setState(() => loading = true);
                await api.register({
                  "name": nameCtrl.text,
                  "email": emailCtrl.text,
                  "address": addressCtrl.text,
                  "password": passwordCtrl.text,
                  "account_type": accountType,
                  "company_name": companyNameCtrl.text,
                  "cfe_number": cfeCtrl.text
                });
                setState(() => loading = false);
                Navigator.pop(context);
              },
              child: const Text("Créer le compte"),
            )
          ],
        ),
      ),
    );
  }
}

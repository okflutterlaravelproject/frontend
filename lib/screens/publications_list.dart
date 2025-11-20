import 'package:flutter/material.dart';
import '../services/services/api_service.dart';

class AddCompanyScreen extends StatefulWidget {
  const AddCompanyScreen({super.key});
  @override
  State<AddCompanyScreen> createState() => _AddCompanyScreenState();
}

class _AddCompanyScreenState extends State<AddCompanyScreen> {
  final api = ApiService();
  final nameCtrl = TextEditingController();
  final cfeCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ajouter une entreprise")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: nameCtrl, decoration: InputDecoration(labelText: "Nom")),
            TextField(controller: cfeCtrl, decoration: InputDecoration(labelText: "Numéro CFE")),
            TextField(controller: addressCtrl, decoration: InputDecoration(labelText: "Adresse")),
            SizedBox(height: 20),
            loading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    child: Text("Enregistrer"),
                    onPressed: () async {
                      setState(() => loading = true);
                      await api.addCompany(
                        nameCtrl.text,
                        cfeCtrl.text,
                        addressCtrl.text,
                      );
                      setState(() => loading = false);
                      Navigator.pop(context);
                    },
                  )
          ],
        ),
      ),
    );
  }
}

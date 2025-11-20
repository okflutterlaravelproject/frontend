import 'package:flutter/material.dart';
import '../services/services/api_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final api = ApiService();
  Map<String, dynamic>? user;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    final data = await api.getProfile();
    setState(() {
      user = data;
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mon Profil"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadUser,
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await api.logout();
              Navigator.pop(context);
            },
          ),
        ],
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : user == null
              ? const Center(child: Text("Impossible de charger le profil"))
              : Padding(
                  padding: const EdgeInsets.all(20),
                  child: ListView(
                    children: [
                      // Nom
                      Text(
                        "Nom : ${user!['name']}",
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),

                      // Email
                      Text(
                        "Email : ${user!['email']}",
                        style: const TextStyle(fontSize: 18),
                      ),
                      const SizedBox(height: 10),

                      // Adresse (si existe)
                      if (user!['address'] != null)
                        Text(
                          "Adresse : ${user!['address']}",
                          style: const TextStyle(fontSize: 18),
                        ),

                      const SizedBox(height: 20),

                      // Type de compte
                      Text(
                        "Type de compte : ${user!['account_type']}",
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),

                      const SizedBox(height: 20),

                      // Entreprises (si compte pro)
                      if (user!['account_type'] == "pro")
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Mes Entreprises :",
                              style: TextStyle(
                                  fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 10),

                            if (user!['companies'] != null &&
                                user!['companies'].length > 0)
                              ...user!['companies'].map<Widget>((comp) {
                                return Card(
                                  child: ListTile(
                                    title: Text(comp['company_name']),
                                    subtitle:
                                        Text("N° CFE : ${comp['cfe_number']}"),
                                  ),
                                );
                              }).toList()
                            else
                              const Text(
                                "Aucune entreprise enregistrée.",
                                style: TextStyle(color: Colors.grey),
                              ),
                          ],
                        ),

                      const SizedBox(height: 20),

                      ElevatedButton(
                        onPressed: loadUser,
                        child: const Text("Actualiser"),
                      )
                    ],
                  ),
                ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../models/user_profile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final nameController = TextEditingController();

  final emailController = TextEditingController();

  final scoreController = TextEditingController();

  late Box<UserProfile> box;

  UserProfile? profile;

  @override
  void initState() {
    super.initState();

    box = Hive.box<UserProfile>(
      'profileBox',
    );

    if (box.isNotEmpty) {
      profile = box.getAt(0);
    }
  }

  Future<void> saveProfile() async {
    UserProfile user = UserProfile(
      name: nameController.text,
      email: emailController.text,
      registerDate: DateTime.now().toString(),
      score: int.parse(
        scoreController.text,
      ),
    );

    await box.clear();

    await box.add(user);

    setState(() {
      profile = user;
    });
  }

  Future<void> deleteProfile() async {
    await box.clear();

    setState(() {
      profile = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Perfil',
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Nome',
              ),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'E-mail',
              ),
            ),
            TextField(
              controller: scoreController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Pontuação',
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: saveProfile,
              child: const Text(
                'Salvar Perfil',
              ),
            ),
            ElevatedButton(
              onPressed: deleteProfile,
              child: const Text(
                'Excluir Perfil',
              ),
            ),
            const SizedBox(height: 20),
            if (profile != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Nome: ${profile!.name}',
                      ),
                      Text(
                        'Email: ${profile!.email}',
                      ),
                      Text(
                        'Cadastro: ${profile!.registerDate}',
                      ),
                      Text(
                        'Pontuação: ${profile!.score}',
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

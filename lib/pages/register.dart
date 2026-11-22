import 'package:flutter/material.dart';

import 'profil.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kasirku'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 12,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(hintText: 'Masukan Nama Lengkap'),
              ),
              TextField(
                controller: addressController,
                decoration: InputDecoration(hintText: 'Masukan Alamat Lengkap'),
              ),
              TextField(
                controller: emailController,
                decoration: InputDecoration(hintText: 'Masukan Email'),
              ),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(hintText: 'Masukan Password'),
                obscureText: true,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ProfilePage(email: emailController.text);
                      },
                    ),
                    (_) => false,
                  );
                },
                child: Text('Daftar Sekarang'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return RegisterPage();
                      },
                    ),
                  );
                },
                child: Text('Sudah punya akun'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

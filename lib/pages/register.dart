import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:kasirku4b/colors.dart';
import 'package:kasirku4b/pages/profil.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isAccept = false;
  bool obsecure = true;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Scaffold(
        appBar: AppBar(title: Text('Daftar')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              // HEADING
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Text(
                    'Selamat Datang',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    'Hi, silakan daftar akun terlebih dahulu',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),

              SizedBox(height: 24),
              SizedBox(
                height: 165,
                child: Image.network(
                  'https://png.pngtree.com/png-vector/20221118/ourmid/pngtree-comicstyle-signup-icon-with-finger-cursor-on-white-background-vector-png-image_41407154.jpg',
                  fit: BoxFit.contain,
                ),
              ),

              SizedBox(height: 24),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  hintText: 'Nama',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong!';
                  } else if (value.length < 3) {
                    return 'Nama minimal 3 karakter';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email tidak boleh kosong!';
                  } else if (!value.contains('@')) {
                    return 'Format email tidak valid!';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: passwordController,
                obscureText: obsecure,
                keyboardType: TextInputType.visiblePassword,
                decoration: InputDecoration(
                  hintText: 'Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        obsecure = !obsecure;
                      });
                    },
                    icon: Icon(
                      obsecure ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password tidak boleh kosong!';
                  } else if (value.length < 6) {
                    return 'Password minimal 6 karakter!';
                  }
                  return null;
                },
              ),
              Row(
                spacing: 8,
                children: [
                  Checkbox(
                    value: isAccept,
                    onChanged: (value) {
                      setState(() {
                        isAccept = value ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: Text(
                      'Dengan menekan Daftar Anda setuju dengan Syarat dan Kebijakan kami.',
                      style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: () {
                  if (!isAccept) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Syarat dan kebijakan wajib disetujui.'),
                      ),
                    );
                  } else if (_formKey.currentState?.validate() == true) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfilePage()),
                      (_) => false,
                    );
                  }
                },
                child: Text('Daftar'),
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  text: 'Sudah punya akun? ',
                  style: Theme.of(context).textTheme.bodyMedium,
                  children: [
                    TextSpan(
                      text: 'Masuk',
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.pop(context);
                        },
                      style: TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

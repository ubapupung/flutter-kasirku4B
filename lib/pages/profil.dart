import 'package:flutter/material.dart';
import 'package:kasirku4b/colors.dart';
import 'package:kasirku4b/pages/login.dart';

class ProfilePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 32,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                CircleAvatar(
                  radius: 52,
                  backgroundImage: NetworkImage(
                    'https://png.pngtree.com/png-vector/20191110/ourmid/pngtree-avatar-icon-profile-icon-member-login-vector-isolated-png-image_1978396.jpg',
                  ),
                ),
                SubtitleText(
                  text: 'Raden Pupung Purnama',
                  textAlign: TextAlign.center,
                ),
              ],
            ),

            Column(
              children: [
                buildTile(label: 'Ubah Profil'),
                Divider(height: 1),
                buildTile(label: 'Perangkat Cetak'),
                Divider(height: 1),
                buildTile(label: 'Bahasa'),
                Divider(height: 1),
                buildTile(label: 'Informasi Aplikasi'),
                Divider(height: 1),
                buildTile(label: 'Layanan pelanggan'),
              ],
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (_) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger,
              ),
              child: Text('Keluar'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.document_scanner),
            label: 'Kasir',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.receipt), label: 'Riwayat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }

  Widget buildTile({required String label}) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: SubtitleText(text: label, weight: FontWeight.w500),
            ),
            Icon(LucideIcons.chevronRight),
          ],
        ),
      ),
    );
  }
}

class SubtitleText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;
  final FontWeight? weight;

  const SubtitleText({
    super.key,
    required this.text,
    this.textAlign,
    this.weight,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(fontSize: 16, fontWeight: weight ?? FontWeight.w600),
    );
  }
}

class RegularText extends StatelessWidget {
  final String text;
  final TextAlign? textAlign;

  const RegularText({super.key, required this.text, this.textAlign});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: Colors.grey,
      ),
    );
  }
}

class LucideIcons {
  static const IconData chevronRight = Icons.chevron_right;
}

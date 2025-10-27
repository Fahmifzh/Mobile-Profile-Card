import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Aplikasi')),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Tentang Aplikasi',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'Aplikasi Profile Card ini dibuat untuk latihan Flutter dasar. '
              'Di dalamnya terdapat contoh penggunaan widget dasar seperti Text, Image, '
              'layout dengan Column dan Row, serta tema dengan font kustom. '
              'Selain itu, pengguna dapat mengubah data profil dan mengatur tema terang,gelap/ikutin sistem.',
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}

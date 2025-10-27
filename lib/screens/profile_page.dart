import 'package:flutter/material.dart';
import 'about_Page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Variabel untuk data profil (bisa diubah lewat form)
  String name = 'Fahmi Fauziah';
  String title = 'Software Engineer';
  String email = 'Ami@gmail.com';
  String phone = '+62 812 3456 7890';

  // Controller untuk input
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  void initState() {
    super.initState();
    nameController.text = name;
    emailController.text = email;
    phoneController.text = phone;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Gambar profil
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    'assets/images/bunga.jpg',
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 16),

                // Nama dan jabatan
                Text(name, style: Theme.of(context).textTheme.titleLarge),
                Text(title, style: const TextStyle(color: Colors.grey)),
                const Divider(height: 30),

                // Deskripsi
                const Text(
                  'web ami, Yapping dan suka belajar Flutter 🌸',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // Form untuk mengubah data profil
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Nama'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: 'Telepon'),
                ),
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      name = nameController.text;
                      email = emailController.text;
                      phone = phoneController.text;
                    });
                  },
                  child: const Text('Simpan Perubahan'),
                ),
                const SizedBox(height: 30),

                // Data kontak
                Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Text('Email: $email'),
                        Text('Telepon: $phone'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Tombol ke halaman tentang
                OutlinedButton.icon(
                  icon: const Icon(Icons.info_outline),
                  label: const Text('Tentang Aplikasi'),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AboutPage()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../services/auth_service.dart';
import '../../screens/auth/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  File? _image;

  @override
  void initState() {
    super.initState();
    _loadAvatar();
  }

  // ===== LOAD AVATAR =====
  Future<void> _loadAvatar() async {
    await AuthService.loadAvatar();

    if (AuthService.avatarPath != null) {
      setState(() {
        _image = File(AuthService.avatarPath!);
      });
    }
  }

  // ===== PICK IMAGE =====
  Future<void> _pickImage() async {
    final pickedFile =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      final file = File(pickedFile.path);

      setState(() {
        _image = file;
      });

      // SAVE PATH
      await AuthService.saveAvatar(pickedFile.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFA1C4FD),
              Color(0xFFC2E9FB),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  "Cá nhân",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                // ===== AVATAR =====
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                          )
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 55,
                        backgroundColor: Colors.white,
                        backgroundImage:
                            _image != null ? FileImage(_image!) : null,
                        child: _image == null
                            ? const Icon(Icons.person,
                                size: 50, color: Colors.blueGrey)
                            : null,
                      ),
                    ),

                    GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                        child: const Icon(Icons.add,
                            color: Colors.white, size: 20),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Text(
                  user?.name ?? "User",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "MSSV: ${user?.mssv ?? ""}",
                  style: const TextStyle(color: Colors.white70),
                ),

                Text(
                  "Email: ${user?.email ?? ""}",
                  style: const TextStyle(color: Colors.white70),
                ),

                const SizedBox(height: 30),

                _menu(Icons.person, "Thông tin cá nhân"),
                _menu(Icons.emoji_events, "Thành tích học tập"),
                _menu(Icons.folder, "Tài liệu cá nhân"),

                _settings(),

                const SizedBox(height: 20),

                _logout(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menu(IconData icon, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueGrey),
        title: Text(text),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }

  Widget _settings() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ExpansionTile(
        leading: const Icon(Icons.settings),
        title: const Text("Cài đặt tài khoản"),
        children: const [
          ListTile(
            leading: Icon(Icons.lock, color: Colors.blue),
            title: Text("Đổi mật khẩu"),
          )
        ],
      ),
    );
  }

  Widget _logout(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          AuthService.logout();

          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.blueGrey,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        child: const Text("Đăng xuất"),
      ),
    );
  }
}
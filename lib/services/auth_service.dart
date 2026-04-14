import 'package:shared_preferences/shared_preferences.dart';

class User {
  final String name;
  final String mssv;
  final String email;

  User({
    required this.name,
    required this.mssv,
    required this.email,
  });
}

class AuthService {
  static Map<String, Map<String, String>> users = {};

  static User? currentUser;
  static String? avatarPath;

  // ===== REGISTER =====
  static Future<void> register({
    required String name,
    required String mssv,
    required String email,
    required String password,
  }) async {
    users[mssv] = {
      "name": name,
      "email": email,
      "password": password,
    };
  }

  // ===== LOGIN =====
  static Future<bool> login(String mssv, String password) async {
    if (users.containsKey(mssv) &&
        users[mssv]!["password"] == password) {
      currentUser = User(
        name: users[mssv]!["name"]!,
        mssv: mssv,
        email: users[mssv]!["email"]!,
      );
      return true;
    }
    return false;
  }

  // ===== SAVE AVATAR =====
  static Future<void> saveAvatar(String path) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('avatar', path);
    avatarPath = path;
  }

  // ===== LOAD AVATAR =====
  static Future<void> loadAvatar() async {
    final prefs = await SharedPreferences.getInstance();
    avatarPath = prefs.getString('avatar');
  }

  // ===== LOGOUT =====
  static void logout() {
    currentUser = null;
    avatarPath = null;
  }
}
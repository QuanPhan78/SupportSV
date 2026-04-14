import 'package:flutter/material.dart';

class SubjectDetailScreen extends StatelessWidget {
  final String name;
  final String score;

  const SubjectDetailScreen({
    super.key,
    required this.name,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: const Color(0xFF2D6CDF),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4A90E2), Color(0xFF2D6CDF)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.3),
                    blurRadius: 12,
                    offset: Offset(0, 6),
                  )
                ],
              ),
              child: Column(
                children: [
                  const Text(
                    "Điểm tổng kết",
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    score,
                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const ListTile(
              leading: Icon(Icons.assignment),
              title: Text("Bài tập"),
              trailing: Text("8.5"),
            ),
            const ListTile(
              leading: Icon(Icons.school),
              title: Text("Giữa kỳ"),
              trailing: Text("8.0"),
            ),
            const ListTile(
              leading: Icon(Icons.emoji_events),
              title: Text("Cuối kỳ"),
              trailing: Text("9.0"),
            ),
          ],
        ),
      ),
    );
  }
}
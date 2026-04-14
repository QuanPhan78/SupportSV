import 'package:flutter/material.dart';
import 'subject_detail_screen.dart';

class SubjectScreen extends StatefulWidget {
  const SubjectScreen({super.key});

  @override
  State<SubjectScreen> createState() => _SubjectScreenState();
}

class _SubjectScreenState extends State<SubjectScreen> {

  String selectedSemester = "Học kỳ 1";

  final Map<String, List<Map<String, dynamic>>> data = {
    "Học kỳ 1": [
      {
        "name": "Lập trình di động",
        "icon": Icons.phone_android,
        "color": Color(0xFF4A90E2),
        "score": "8.5"
      },
      {
        "name": "Toán cao cấp",
        "icon": Icons.calculate,
        "color": Color(0xFF50C878),
        "score": "7.8"
      },
    ],
    "Học kỳ 2": [
      {
        "name": "Cấu trúc dữ liệu",
        "icon": Icons.storage,
        "color": Color(0xFFFFA726),
        "score": "9.0"
      },
      {
        "name": "Trí tuệ nhân tạo",
        "icon": Icons.smart_toy,
        "color": Color(0xFF9C27B0),
        "score": "8.9"
      },
    ]
  };

  @override
  Widget build(BuildContext context) {
    final subjects = data[selectedSemester]!;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text("Môn học"),
        backgroundColor: const Color(0xFF2D6CDF),
        elevation: 0,
      ),

      body: Column(
        children: [

          // Dropdown học kỳ
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, 4),
                )
              ],
            ),
            child: DropdownButton<String>(
              value: selectedSemester,
              isExpanded: true,
              underline: const SizedBox(),
              icon: const Icon(Icons.keyboard_arrow_down),
              items: data.keys.map((e) {
                return DropdownMenuItem(
                  value: e,
                  child: Text(e),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedSemester = value!;
                });
              },
            ),
          ),

          // Danh sách môn
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: subjects.length,
              itemBuilder: (context, index) {
                final subject = subjects[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SubjectDetailScreen(
                          name: subject["name"],
                          score: subject["score"],
                        ),
                      ),
                    );
                  },

                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),

                      // Gradient cho đẹp
                      gradient: LinearGradient(
                        colors: [
                          subject["color"].withOpacity(0.9),
                          subject["color"]
                        ],
                      ),

                      boxShadow: [
                        BoxShadow(
                          color: subject["color"].withOpacity(0.4),
                          blurRadius: 12,
                          offset: Offset(0, 6),
                        )
                      ],
                    ),

                    child: Row(
                      children: [

                        // ICON
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            subject["icon"],
                            color: Colors.white,
                            size: 28,
                          ),
                        ),

                        const SizedBox(width: 16),

                        // TEXT
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                subject["name"],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                "Nhấn để xem điểm",
                                style: TextStyle(
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(
                          Icons.arrow_forward_ios,
                          color: Colors.white,
                          size: 16,
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
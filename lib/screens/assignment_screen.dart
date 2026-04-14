import 'package:flutter/material.dart';

class Assignment {
  final String title;
  final String course;
  final String tag;
  final String date;
  final String? timeLeft;
  final int totalPoints;
  final double? earnedPoints;
  final String status;
  final bool isCompleted;

  Assignment({
    required this.title,
    required this.course,
    required this.tag,
    required this.date,
    this.timeLeft,
    required this.totalPoints,
    this.earnedPoints,
    required this.status,
    this.isCompleted = false,
  });
}

class AssignmentScreen extends StatefulWidget {
  const AssignmentScreen({super.key});

  @override
  State<AssignmentScreen> createState() => _AssignmentScreenState();
}

class _AssignmentScreenState extends State<AssignmentScreen> {
  int _currentTabIndex = 0;

  final List<Assignment> upcomingList = [
    Assignment(
      tag: "Bài tập lớn",
      title: "Website E-commerce",
      course: "Web",
      date: "06/03/2026",
      timeLeft: "2 ngày nữa",
      totalPoints: 30,
      status: "Khẩn cấp",
    ),
  ];

  final List<Assignment> completedList = [
    Assignment(
      tag: "Lab",
      title: "HTML/CSS",
      course: "Web",
      date: "28/02/2026",
      totalPoints: 10,
      earnedPoints: 9.5,
      status: "Hoàn thành",
      isCompleted: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final list = _currentTabIndex == 0 ? upcomingList : completedList;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),

      appBar: AppBar(
        title: const Text(
          "Bài tập",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: Column(
        children: [
          _buildTabs(),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              itemBuilder: (_, i) => _card(list[i]),
            ),
          )
        ],
      ),
    );
  }

  // ===== TAB =====
  Widget _buildTabs() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          _tab("Sắp tới", 0),
          _tab("Hoàn thành", 1),
        ],
      ),
    );
  }

  Widget _tab(String t, int i) {
    bool active = _currentTabIndex == i;

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _currentTabIndex = i),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            boxShadow: active
                ? [const BoxShadow(color: Colors.black12, blurRadius: 4)]
                : [],
          ),
          child: Text(
            t,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: active ? FontWeight.bold : FontWeight.normal,
              color: active ? Colors.black : Colors.grey,
            ),
          ),
        ),
      ),
    );
  }

  // ===== CARD UI (GIỐNG FILE 1) =====
  Widget _card(Assignment item) {
    bool isUrgent = item.status == "Khẩn cấp";
    bool isDone = item.isCompleted;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: !isDone && isUrgent
            ? const Border(left: BorderSide(color: Colors.red, width: 4))
            : Border.all(color: Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _badge(item.tag, Colors.grey[100]!, Colors.black54),

                _badge(
                  item.status,
                  isDone
                      ? const Color(0xFFE8F5E9)
                      : (isUrgent ? Colors.red[50]! : Colors.orange[50]!),
                  isDone
                      ? const Color(0xFF4CAF50)
                      : (isUrgent ? Colors.red : Colors.orange),
                  icon: isDone ? Icons.check_circle_outline : null,
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              item.title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              item.course,
              style: TextStyle(color: Colors.grey[500]),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Icon(Icons.access_time, size: 18, color: Colors.grey[400]),
                const SizedBox(width: 6),
                Text(item.date,
                    style: TextStyle(color: Colors.grey[600], fontSize: 13)),

                if (item.timeLeft != null) ...[
                  const SizedBox(width: 12),
                  Text(item.timeLeft!,
                      style:
                          TextStyle(color: Colors.grey[600], fontSize: 13)),
                ],

                const Spacer(),

                RichText(
                  text: TextSpan(
                    style: const TextStyle(color: Colors.black54),
                    children: [
                      TextSpan(text: "${item.totalPoints} điểm "),
                      if (isDone)
                        TextSpan(
                          text: "${item.earnedPoints}",
                          style: const TextStyle(
                            color: Color(0xFF2E7D32),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ===== BADGE =====
  Widget _badge(String label, Color bg, Color color, {IconData? icon}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) Icon(icon, size: 14, color: color),
          if (icon != null) const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
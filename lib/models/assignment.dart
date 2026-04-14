class Assignment {
  final String title;
  final String dueDate;
  final bool isOverdue;

  Assignment({
    required this.title,
    required this.dueDate,
    this.isOverdue = false,
  });
}

final dummyAssignments = [
  Assignment(title: "Báo cáo Thực tập điện", dueDate: "Hôm nay 23/03", isOverdue: true),
  Assignment(title: "Báo cáo Đồ án Tự động hóa", dueDate: "Trong tuần"),
  Assignment(title: "Bài tập C++ / OpenCV", dueDate: "Sắp đến"),
];
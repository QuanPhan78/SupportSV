import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';

import '../models/message.dart';
import '../services/ai_service.dart';
import '../widgets/chat_bubble.dart';

class AILearningScreen extends StatefulWidget {
  @override
  _AILearningScreenState createState() => _AILearningScreenState();
}

class _AILearningScreenState extends State<AILearningScreen>
    with SingleTickerProviderStateMixin {
  List<Message> messages = [];

  TextEditingController controller = TextEditingController();

  String documentText = "";

  bool isLoading = false;
  int currentTab = 0;

  // 🌈 Animation gradient
  late AnimationController _controller;
  late Animation<Color?> color1;
  late Animation<Color?> color2;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: Duration(seconds: 6))
          ..repeat(reverse: true);

    color1 = ColorTween(
      begin: Color(0xFFB5EAD7),
      end: Color(0xFFC7CEEA),
    ).animate(_controller);

    color2 = ColorTween(
      begin: Color(0xFFFFDAC1),
      end: Color(0xFFE2F0CB),
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ================= UPLOAD =================
  Future<void> pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'txt'],
    );

    if (result != null) {
      File file = File(result.files.single.path!);

      setState(() => isLoading = true);

      try {
        String text = "";

        if (file.path.endsWith(".txt")) {
          text = await file.readAsString();
        } else {
          final bytes = await file.readAsBytes();
          final PdfDocument document = PdfDocument(inputBytes: bytes);

          for (int i = 0; i < document.pages.count; i++) {
            text += PdfTextExtractor(document)
                .extractText(startPageIndex: i, endPageIndex: i);
          }

          document.dispose();
        }

        // 🔥 FIX lỗi "ships" → ép AI hiểu đúng TOEIC
        documentText = """
Đây là tài liệu học TOEIC. Hãy hiểu nội dung theo ngữ cảnh học tiếng Anh, không suy đoán sai.

$text
""";

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("✅ Upload thành công")),
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Lỗi đọc file")),
        );
      }

      setState(() => isLoading = false);
    }
  }

  // ================= SUMMARY =================
  void generateSummary() async {
    if (documentText.isEmpty) return;

    setState(() => isLoading = true);

    String result = await AIService.askAI(
      "$documentText\n\n👉 Tóm tắt nội dung thành bullet points dễ học",
    );

    messages.add(Message(text: result, isUser: false));

    setState(() => isLoading = false);
  }

  // ================= FLASHCARD =================
  void generateFlashcard() async {
    if (documentText.isEmpty) return;

    setState(() => isLoading = true);

    String result = await AIService.askAI(
      "$documentText\n\n👉 Tạo flashcard dạng Q&A dễ học",
    );

    messages.add(Message(text: result, isUser: false));

    setState(() => isLoading = false);
  }

  // ================= CHAT =================
  void sendMessage() async {
    if (controller.text.isEmpty) return;

    String userText = controller.text;

    messages.add(Message(text: userText, isUser: true));
    setState(() => isLoading = true);

    controller.clear();

    // 🔥 giữ context tài liệu
    String prompt = """
Dựa vào tài liệu sau:
$documentText

Câu hỏi: $userText
""";

    String reply = await AIService.askAI(prompt);

    messages.add(Message(text: reply, isUser: false));

    setState(() => isLoading = false);
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        return Scaffold(
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color1.value!, color2.value!],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  _buildHeader(),
                  _buildTabs(),

                  // 👉 Upload riêng (không dính chat nữa)
                  if (currentTab != 2) _buildUpload(),

                  Expanded(child: _buildContent()),

                  if (currentTab == 2) _buildChatInput(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Text(
        "📚 AI Học Tập",
        style: TextStyle(
            fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal[800]),
      ),
    );
  }

  // TAB
  Widget _buildTabs() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _tab("Tóm tắt", 0),
        _tab("Flashcard", 1),
        _tab("Hỏi đáp", 2),
      ],
    );
  }

  Widget _tab(String title, int index) {
    return GestureDetector(
      onTap: () => setState(() => currentTab = index),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: currentTab == index ? Colors.teal : Colors.black54,
            ),
          ),
          if (currentTab == index)
            Container(height: 2, width: 40, color: Colors.teal)
        ],
      ),
    );
  }

  // UPLOAD UI
  Widget _buildUpload() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: ElevatedButton.icon(
        onPressed: pickFile,
        icon: Icon(Icons.upload_file),
        label: Text("Upload PDF / TXT"),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.teal,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      ),
    );
  }

  // CONTENT
  Widget _buildContent() {
    if (currentTab == 0) {
      return Center(
        child: ElevatedButton(
          onPressed: generateSummary,
          child: Text("Tạo tóm tắt"),
        ),
      );
    }

    if (currentTab == 1) {
      return Center(
        child: ElevatedButton(
          onPressed: generateFlashcard,
          child: Text("Tạo flashcard"),
        ),
      );
    }

    // CHAT
    return ListView(
      padding: EdgeInsets.all(10),
      children: messages.map((m) => ChatBubble(message: m)).toList(),
    );
  }

  // CHAT INPUT
  Widget _buildChatInput() {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Hỏi về tài liệu...",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
            ),
          ),
          SizedBox(width: 10),
          IconButton(
            icon: Icon(Icons.send, color: Colors.teal),
            onPressed: sendMessage,
          )
        ],
      ),
    );
  }
}
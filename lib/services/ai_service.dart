import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static const String apiKey = "AIzaSyA1hsifkZaaiR_54PYff5EtOLCd7zt12i4";

  static const String model =
      "models/gemini-2.5-flash"; 

  // ================= MAIN =================
  static Future<String> askAI(String prompt) async {
    try {
      return await _callAPI(prompt);
    } catch (e) {
      // retry nếu lỗi (503, timeout...)
      await Future.delayed(Duration(seconds: 2));
      try {
        return await _callAPI(prompt);
      } catch (e) {
        return "⚠️ AI đang quá tải, thử lại sau nha!";
      }
    }
  }

  // ================= CALL API =================
  static Future<String> _callAPI(String prompt) async {
    final url = Uri.parse(
      "https://generativelanguage.googleapis.com/v1/$model:generateContent?key=$apiKey",
    );

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": prompt}
            ]
          }
        ]
      }),
    );

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    final data = jsonDecode(response.body);

    // ================= SUCCESS =================
    if (response.statusCode == 200) {
      if (data["candidates"] != null &&
          data["candidates"].length > 0 &&
          data["candidates"][0]["content"] != null) {
        return data["candidates"][0]["content"]["parts"][0]["text"];
      } else {
        return "⚠️ AI không trả về dữ liệu";
      }
    }

    // ================= ERROR HANDLE =================
    if (data["error"] != null) {
      int code = data["error"]["code"];

      if (code == 503) {
        return "⚠️ AI đang quá tải, thử lại sau vài giây nha!";
      } else if (code == 429) {
        return "⚠️ Bạn gửi quá nhiều request, chậm lại xíu nha!";
      } else if (code == 400) {
        return "⚠️ Nội dung gửi lên quá dài hoặc sai format!";
      }
    }

    return "❌ Lỗi AI không xác định!";
  }
}
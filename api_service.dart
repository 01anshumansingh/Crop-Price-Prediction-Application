import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Use localhost instead of 127.0.0.1 for Chrome Web
  final String baseUrl = "http://localhost:5000";

  Future<Map<String, dynamic>> predictPrice(Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/predict"),
        headers: {"Content-Type": "application/json"},
        body: json.encode(data),
      );

      if (response.statusCode == 200) {
        // Explicitly map the data to prevent null errors
        final Map<String, dynamic> decodedData = Map<String, dynamic>.from(json.decode(response.body));
        return decodedData;
      } else {
        print("Server Error: ${response.statusCode}");
        return {"success": false, "prediction": 0.0};
      }
    } catch (e) {
      print("Connection Error: $e");
      return {"success": false, "prediction": 0.0};
    }
  }
}
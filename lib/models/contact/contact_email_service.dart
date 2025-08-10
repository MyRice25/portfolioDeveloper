import 'package:http/http.dart' as http;
import 'dart:convert';

class ContactService {
  static const String serviceId = 'service_hv0nu4n';
  static const String templateId = 'template_bvqddqc';
  static const String publicKey = 'W1fB--pLXYqoehctp';

  static Future<void> sendEmail({
    required String name,
    required String email,
    required String phone,
    required String message,
  }) async {
    final url = Uri.parse('https://api.emailjs.com/api/v1.0/email/send');
    final body = jsonEncode({
      'service_id': serviceId,
      'template_id': templateId,
      'user_id': publicKey,
      'template_params': {
        'name': name,
        'email': email,
        'phone': phone,
        'message': message,
      },
    });
    final response = await http.post(
      url,
      headers: {
        'origin': 'http://localhost', // Có thể để trống hoặc domain
        'Content-Type': 'application/json',
      },
      body: body,
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to send email: ${response.body}');
    }
  }
}

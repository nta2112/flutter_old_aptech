import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://example.com/api';

  // Phương thức gọi API để lấy dữ liệu tài khoản từ máy chủ
  static Future<String> getAccountData() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/account'));
      if (response.statusCode == 200) {
        return response.body; // Trả về dữ liệu tài khoản dưới dạng chuỗi JSON
      } else {
        throw Exception('Failed to load account data');
      }
    } catch (e) {
      throw Exception('Failed to load account data: $e');
    }
  }

  // Phương thức gọi API để lấy danh sách giao dịch từ máy chủ
  static Future<List<String>> getTransactionList() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/transactions'));
      if (response.statusCode == 200) {
        // Parse dữ liệu nhận được thành danh sách chuỗi
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((transaction) => transaction.toString()).toList();
      } else {
        throw Exception('Failed to load transaction list');
      }
    } catch (e) {
      throw Exception('Failed to load transaction list: $e');
    }
  }

  // Phương thức gọi API để cập nhật dữ liệu thu nhập
  static Future<void> updateIncomeData(double amount, String source) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/update_income'),
        body: jsonEncode({'amount': amount, 'source': source}),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode != 200) {
        throw Exception('Failed to update income data');
      }
    } catch (e) {
      throw Exception('Failed to update income data: $e');
    }
  }

  // Phương thức gọi API để cập nhật dữ liệu chi tiêu
  static Future<void> updateExpenseData(double amount, String category) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/update_expense'),
        body: jsonEncode({'amount': amount, 'category': category}),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode != 200) {
        throw Exception('Failed to update expense data');
      }
    } catch (e) {
      throw Exception('Failed to update expense data: $e');
    }
  }
}

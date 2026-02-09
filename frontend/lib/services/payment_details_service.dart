import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/payment_details_model.dart';
import 'auth_service.dart';

class PaymentDetailsService {
  final AuthService _authService = AuthService();

  Future<Map<String, dynamic>> getPaymentDetails() async {
    try {
      final response = await http.get(
        Uri.parse(AppConstants.paymentDetailsUrl),
        headers: _authService.getAuthHeaders(),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        return {
          'success': true,
          'paymentDetails': PaymentDetailsModel.fromJson(data['paymentDetails'])
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to fetch payment details'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> updatePaymentDetails({
    required String qrCodeUrl,
    required String upiId,
    required String bankName,
    required String accountNumber,
    required String ifscCode,
    required String accountHolderName,
  }) async {
    try {
      final response = await http.put(
        Uri.parse(AppConstants.paymentDetailsUrl),
        headers: _authService.getAuthHeaders(),
        body: jsonEncode({
          'qrCodeUrl': qrCodeUrl,
          'upiId': upiId,
          'bankName': bankName,
          'accountNumber': accountNumber,
          'ifscCode': ifscCode,
          'accountHolderName': accountHolderName,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        return {
          'success': true,
          'paymentDetails': PaymentDetailsModel.fromJson(data['paymentDetails'])
        };
      } else {
        return {
          'success': false,
          'message': data['message'] ?? 'Failed to update payment details'
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: ${e.toString()}'};
    }
  }
}


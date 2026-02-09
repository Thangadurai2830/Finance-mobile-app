import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/loan_model.dart';
import 'auth_service.dart';

class LoanService {
  final AuthService _authService = AuthService();

  Future<Map<String, dynamic>> createLoan({
    required String customerId,
    required String customerName,
    required String customerMobile,
    required double principalAmount,
    required double interestRate,
    required int totalDays,
    required String paymentFrequency,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(AppConstants.loanUrl),
        headers: _authService.getAuthHeaders(),
        body: jsonEncode({
          'customerId': customerId,
          'customerName': customerName,
          'customerMobile': customerMobile,
          'principalAmount': principalAmount,
          'interestRate': interestRate,
          'totalDays': totalDays,
          'paymentFrequency': paymentFrequency,
        }),
      );

      final data = jsonDecode(response.body);

      if ((response.statusCode == 201 || response.statusCode == 200) && data['success'] == true) {
        return {'success': true, 'loan': LoanModel.fromJson(data['loan'])};
      } else {
        return {'success': false, 'message': data['message'] ?? 'Failed to create loan'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> getAllLoans() async {
    try {
      final response = await http.get(
        Uri.parse(AppConstants.loanUrl),
        headers: _authService.getAuthHeaders(),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        final loansList = data['loans'] as List;
        final loans = loansList.map((json) => LoanModel.fromJson(json)).toList();
        return {'success': true, 'loans': loans};
      } else {
        return {'success': false, 'message': data['message'] ?? 'Failed to fetch loans'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> getCustomerLoans(String customerId) async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.loanUrl}/customer/$customerId'),
        headers: _authService.getAuthHeaders(),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        final loansList = data['loans'] as List;
        final loans = loansList.map((json) => LoanModel.fromJson(json)).toList();
        return {'success': true, 'loans': loans};
      } else {
        return {'success': false, 'message': data['message'] ?? 'Failed to fetch loans'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> getLoanById(String loanId) async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.loanUrl}/$loanId'),
        headers: _authService.getAuthHeaders(),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        return {'success': true, 'loan': LoanModel.fromJson(data['loan'])};
      } else {
        return {'success': false, 'message': data['message'] ?? 'Failed to fetch loan'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> makePayment({
    required String loanId,
    required double amount,
    required String paymentMethod,
    String? transactionId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('${AppConstants.paymentUrl}'),
        headers: _authService.getAuthHeaders(),
        body: jsonEncode({
          'loanId': loanId,
          'amount': amount,
          'paymentMethod': paymentMethod,
          'transactionId': transactionId,
        }),
      );

      final data = jsonDecode(response.body);

      if ((response.statusCode == 201 || response.statusCode == 200) && data['success'] == true) {
        // Backend returns payment and loan in response
        final paymentJson = Map<String, dynamic>.from(data['payment']);
        paymentJson['loanId'] = loanId; // Add loanId to payment
        
        return {
          'success': true,
          'payment': PaymentModel.fromJson(paymentJson),
          'loan': data['loan'] != null ? LoanModel.fromJson(data['loan']) : null,
        };
      } else {
        return {'success': false, 'message': data['message'] ?? 'Payment failed'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: ${e.toString()}'};
    }
  }

  Future<Map<String, dynamic>> verifyPayment(String paymentId) async {
    try {
      final response = await http.put(
        Uri.parse('${AppConstants.paymentUrl}/$paymentId/verify'),
        headers: _authService.getAuthHeaders(),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['success'] == true) {
        // Backend returns payment and loan in response
        final paymentJson = Map<String, dynamic>.from(data['payment']);
        // Get loanId from the loan object if available
        if (data['loan'] != null) {
          paymentJson['loanId'] = data['loan']['_id'] ?? data['loan']['id'] ?? '';
        }
        
        return {
          'success': true,
          'payment': PaymentModel.fromJson(paymentJson),
          'loan': data['loan'] != null ? LoanModel.fromJson(data['loan']) : null,
        };
      } else {
        return {'success': false, 'message': data['message'] ?? 'Verification failed'};
      }
    } catch (e) {
      return {'success': false, 'message': 'Network error: ${e.toString()}'};
    }
  }
}


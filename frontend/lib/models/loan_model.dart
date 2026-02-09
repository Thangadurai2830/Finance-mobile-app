class LoanModel {
  final String id;
  final String customerId;
  final String customerName;
  final String customerMobile;
  final double principalAmount;
  final double interestRate;
  final int totalDays;
  final String paymentFrequency; // 'daily', 'weekly', 'monthly', 'yearly'
  final double dailyAmount;
  final double totalAmount; // Principal + Interest
  final double paidAmount;
  final double remainingAmount;
  final int daysPaid;
  final int daysRemaining;
  final DateTime startDate;
  final DateTime expectedEndDate;
  final String status; // 'active', 'completed', 'overdue'
  final List<PaymentModel> payments;
  final DateTime createdAt;
  final DateTime updatedAt;

  LoanModel({
    required this.id,
    required this.customerId,
    required this.customerName,
    required this.customerMobile,
    required this.principalAmount,
    required this.interestRate,
    required this.totalDays,
    required this.paymentFrequency,
    required this.dailyAmount,
    required this.totalAmount,
    required this.paidAmount,
    required this.remainingAmount,
    required this.daysPaid,
    required this.daysRemaining,
    required this.startDate,
    required this.expectedEndDate,
    required this.status,
    required this.payments,
    required this.createdAt,
    required this.updatedAt,
  });

  factory LoanModel.fromJson(Map<String, dynamic> json) {
    return LoanModel(
      id: json['_id'] ?? json['id'] ?? '',
      customerId: json['customerId'] ?? '',
      customerName: json['customerName'] ?? '',
      customerMobile: json['customerMobile'] ?? '',
      principalAmount: (json['principalAmount'] ?? 0).toDouble(),
      interestRate: (json['interestRate'] ?? 0).toDouble(),
      totalDays: json['totalDays'] ?? 0,
      paymentFrequency: json['paymentFrequency'] ?? 'daily',
      dailyAmount: (json['dailyAmount'] ?? 0).toDouble(),
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      paidAmount: (json['paidAmount'] ?? 0).toDouble(),
      remainingAmount: (json['remainingAmount'] ?? 0).toDouble(),
      daysPaid: json['daysPaid'] ?? 0,
      daysRemaining: json['daysRemaining'] ?? 0,
      startDate: json['startDate'] != null
          ? DateTime.parse(json['startDate'])
          : DateTime.now(),
      expectedEndDate: json['expectedEndDate'] != null
          ? DateTime.parse(json['expectedEndDate'])
          : DateTime.now(),
      status: json['status'] ?? 'active',
      payments: (json['payments'] as List<dynamic>?)
              ?.map((p) {
                final paymentJson = Map<String, dynamic>.from(p);
                paymentJson['loanId'] = json['_id'] ?? json['id'] ?? '';
                return PaymentModel.fromJson(paymentJson);
              })
              .toList() ??
          [],
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerId': customerId,
      'customerName': customerName,
      'customerMobile': customerMobile,
      'principalAmount': principalAmount,
      'interestRate': interestRate,
      'totalDays': totalDays,
      'paymentFrequency': paymentFrequency,
      'dailyAmount': dailyAmount,
      'totalAmount': totalAmount,
      'paidAmount': paidAmount,
      'remainingAmount': remainingAmount,
      'daysPaid': daysPaid,
      'daysRemaining': daysRemaining,
      'startDate': startDate.toIso8601String(),
      'expectedEndDate': expectedEndDate.toIso8601String(),
      'status': status,
      'payments': payments.map((p) => p.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  double get progressPercentage =>
      totalAmount > 0 ? (paidAmount / totalAmount) * 100 : 0;

  bool get isCompleted => status == 'completed';
  bool get isActive => status == 'active';
  bool get isOverdue => status == 'overdue';
}

class PaymentModel {
  final String id;
  final String loanId;
  final double amount;
  final DateTime paymentDate;
  final int dayNumber;
  final String paymentMethod; // 'upi', 'qr', 'bank'
  final String? transactionId;
  final bool isVerified;
  final DateTime createdAt;

  PaymentModel({
    required this.id,
    required this.loanId,
    required this.amount,
    required this.paymentDate,
    required this.dayNumber,
    required this.paymentMethod,
    this.transactionId,
    required this.isVerified,
    required this.createdAt,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['_id'] ?? json['id'] ?? '',
      loanId: json['loanId'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      paymentDate: json['paymentDate'] != null
          ? DateTime.parse(json['paymentDate'])
          : DateTime.now(),
      dayNumber: json['dayNumber'] ?? 0,
      paymentMethod: json['paymentMethod'] ?? 'upi',
      transactionId: json['transactionId'],
      isVerified: json['isVerified'] ?? false,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'loanId': loanId,
      'amount': amount,
      'paymentDate': paymentDate.toIso8601String(),
      'dayNumber': dayNumber,
      'paymentMethod': paymentMethod,
      'transactionId': transactionId,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}


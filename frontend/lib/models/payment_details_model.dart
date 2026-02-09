class PaymentDetailsModel {
  final String id;
  final String qrCodeUrl;
  final String upiId;
  final String bankName;
  final String accountNumber;
  final String ifscCode;
  final String accountHolderName;
  final DateTime updatedAt;

  PaymentDetailsModel({
    required this.id,
    required this.qrCodeUrl,
    required this.upiId,
    required this.bankName,
    required this.accountNumber,
    required this.ifscCode,
    required this.accountHolderName,
    required this.updatedAt,
  });

  factory PaymentDetailsModel.fromJson(Map<String, dynamic> json) {
    return PaymentDetailsModel(
      id: json['_id'] ?? json['id'] ?? '',
      qrCodeUrl: json['qrCodeUrl'] ?? '',
      upiId: json['upiId'] ?? '',
      bankName: json['bankName'] ?? '',
      accountNumber: json['accountNumber'] ?? '',
      ifscCode: json['ifscCode'] ?? '',
      accountHolderName: json['accountHolderName'] ?? '',
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'qrCodeUrl': qrCodeUrl,
      'upiId': upiId,
      'bankName': bankName,
      'accountNumber': accountNumber,
      'ifscCode': ifscCode,
      'accountHolderName': accountHolderName,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}


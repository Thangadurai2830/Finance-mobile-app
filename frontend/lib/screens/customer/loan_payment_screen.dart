import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../constants/app_constants.dart';
import '../../models/loan_model.dart';
import '../../models/payment_details_model.dart';
import '../../services/loan_service.dart';
import '../../services/payment_details_service.dart';

class LoanPaymentScreen extends StatefulWidget {
  final LoanModel loan;

  const LoanPaymentScreen({super.key, required this.loan});

  @override
  State<LoanPaymentScreen> createState() => _LoanPaymentScreenState();
}

class _LoanPaymentScreenState extends State<LoanPaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _transactionIdController = TextEditingController();
  final _loanService = LoanService();
  final _paymentDetailsService = PaymentDetailsService();

  bool _isLoading = true;
  bool _isSubmitting = false;
  String _selectedPaymentMethod = 'upi';
  PaymentDetailsModel? _paymentDetails;

  @override
  void initState() {
    super.initState();
    _amountController.text = widget.loan.dailyAmount.toStringAsFixed(0);
    _loadPaymentDetails();
  }

  @override
  void dispose() {
    _amountController.dispose();
    _transactionIdController.dispose();
    super.dispose();
  }

  Future<void> _loadPaymentDetails() async {
    setState(() => _isLoading = true);

    final result = await _paymentDetailsService.getPaymentDetails();

    if (result['success']) {
      setState(() {
        _paymentDetails = result['paymentDetails'];
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _handlePayment() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    final result = await _loanService.makePayment(
      loanId: widget.loan.id,
      amount: double.parse(_amountController.text),
      paymentMethod: _selectedPaymentMethod,
      transactionId: _transactionIdController.text.trim().isEmpty
          ? null
          : _transactionIdController.text.trim(),
    );

    setState(() => _isSubmitting = false);

    if (!mounted) return;

    if (result['success']) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppConstants.msgPaymentSuccess),
          backgroundColor: AppConstants.successColor,
        ),
      );
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result['message']),
          backgroundColor: AppConstants.errorColor,
        ),
      );
    }
  }

  void _showQRCode() {
    if (_paymentDetails?.qrCodeUrl == null ||
        _paymentDetails!.qrCodeUrl.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('QR code not available'),
          backgroundColor: AppConstants.warningColor,
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Payment QR Code',
                    style: TextStyle(
                      fontSize: AppConstants.fontSizeTitle,
                      fontWeight: FontWeight.bold,
                      color: AppConstants.primaryColor,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingLarge),
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Image.network(
                  _paymentDetails!.qrCodeUrl,
                  height: 300,
                  width: 300,
                  errorBuilder: (context, error, stackTrace) =>
                      const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.error, size: 80, color: Colors.grey),
                      SizedBox(height: 8),
                      Text('Failed to load QR code'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),
              Container(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                decoration: BoxDecoration(
                  color: AppConstants.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.info_outline,
                      color: AppConstants.primaryColor,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Scan to pay ₹${_amountController.text}',
                      style: const TextStyle(
                        fontSize: AppConstants.fontSizeLarge,
                        fontWeight: FontWeight.bold,
                        color: AppConstants.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.paddingLarge),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppConstants.primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                    ),
                  ),
                  child: const Text('Close'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Make Payment'),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(AppConstants.paddingLarge),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Loan Summary Card
                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(AppConstants.paddingMedium),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Loan Summary',
                              style: TextStyle(
                                fontSize: AppConstants.fontSizeLarge,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: AppConstants.paddingMedium),
                            _buildSummaryRow('Remaining Amount',
                                '₹${widget.loan.remainingAmount.toStringAsFixed(0)}'),
                            _buildSummaryRow('Daily Amount',
                                '₹${widget.loan.dailyAmount.toStringAsFixed(0)}'),
                            _buildSummaryRow('Days Remaining',
                                '${widget.loan.daysRemaining} days'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingLarge),

                    // Amount Input
                    Text(
                      'Payment Amount',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryColor,
                          ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    TextFormField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Amount (₹)',
                        prefixIcon: const Icon(Icons.currency_rupee),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMedium),
                        ),
                        helperText: 'You can pay extra or total amount',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter amount';
                        }
                        final amount = double.tryParse(value);
                        if (amount == null || amount <= 0) {
                          return 'Please enter a valid amount';
                        }
                        if (amount > widget.loan.remainingAmount) {
                          return 'Amount cannot exceed remaining amount';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    // Quick Amount Buttons
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              _amountController.text =
                                  widget.loan.dailyAmount.toStringAsFixed(0);
                            },
                            child: Text('Daily (₹${widget.loan.dailyAmount.toStringAsFixed(0)})'),
                          ),
                        ),
                        const SizedBox(width: AppConstants.paddingSmall),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              _amountController.text =
                                  widget.loan.remainingAmount.toStringAsFixed(0);
                            },
                            child: const Text('Full Amount'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppConstants.paddingLarge),

                    // Payment Method
                    Text(
                      'Payment Method',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryColor,
                          ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    ...AppConstants.paymentMethods.map((method) {
                      return RadioListTile<String>(
                        title: Text(AppConstants.getPaymentMethodLabel(method)),
                        value: method,
                        groupValue: _selectedPaymentMethod,
                        onChanged: (value) {
                          setState(() => _selectedPaymentMethod = value!);
                        },
                      );
                    }),
                    const SizedBox(height: AppConstants.paddingLarge),

                    // Payment Details
                    if (_paymentDetails != null) ...[
                      Text(
                        'Payment Details',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppConstants.primaryColor,
                            ),
                      ),
                      const SizedBox(height: AppConstants.paddingMedium),

                      Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMedium),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(AppConstants.paddingMedium),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (_selectedPaymentMethod == 'qr') ...[
                                // QR Code Section
                                Text(
                                  'QR Code',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppConstants.primaryColor,
                                      ),
                                ),
                                const SizedBox(height: AppConstants.paddingMedium),
                                Container(
                                  height: 250,
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade50,
                                    borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: _paymentDetails!.qrCodeUrl.isNotEmpty
                                      ? ClipRRect(
                                          borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                                          child: Image.network(
                                            _paymentDetails!.qrCodeUrl,
                                            fit: BoxFit.contain,
                                            errorBuilder: (context, error, stackTrace) =>
                                                const Center(
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Icon(
                                                    Icons.qr_code,
                                                    size: 80,
                                                    color: Colors.grey,
                                                  ),
                                                  SizedBox(height: 8),
                                                  Text(
                                                    'QR Code not available',
                                                    style: TextStyle(color: Colors.grey),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        )
                                      : const Center(
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.qr_code,
                                                size: 80,
                                                color: Colors.grey,
                                              ),
                                              SizedBox(height: 8),
                                              Text(
                                                'QR Code not available',
                                                style: TextStyle(color: Colors.grey),
                                              ),
                                            ],
                                          ),
                                        ),
                                ),
                                const SizedBox(height: AppConstants.paddingMedium),
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton.icon(
                                    onPressed: _paymentDetails!.qrCodeUrl.isNotEmpty
                                        ? _showQRCode
                                        : null,
                                    icon: const Icon(Icons.qr_code_scanner),
                                    label: const Text('View Full Screen QR Code'),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppConstants.primaryColor,
                                      side: const BorderSide(color: AppConstants.primaryColor),
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                    ),
                                  ),
                                ),
                              ] else if (_selectedPaymentMethod == 'upi') ...[
                                // UPI Details Section
                                Text(
                                  'UPI Details',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppConstants.primaryColor,
                                      ),
                                ),
                                const SizedBox(height: AppConstants.paddingMedium),
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade50,
                                    borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                                    border: Border.all(color: Colors.grey.shade300),
                                  ),
                                  child: ListTile(
                                    leading: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppConstants.primaryColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.account_balance_wallet,
                                        color: AppConstants.primaryColor,
                                      ),
                                    ),
                                    title: const Text(
                                      'UPI ID',
                                      style: TextStyle(
                                        fontSize: AppConstants.fontSizeSmall,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    subtitle: Text(
                                      _paymentDetails!.upiId,
                                      style: const TextStyle(
                                        fontSize: AppConstants.fontSizeLarge,
                                        fontWeight: FontWeight.bold,
                                        color: AppConstants.textPrimary,
                                      ),
                                    ),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.copy, color: AppConstants.primaryColor),
                                      onPressed: () {
                                        Clipboard.setData(ClipboardData(text: _paymentDetails!.upiId));
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text('UPI ID copied to clipboard'),
                                            backgroundColor: AppConstants.successColor,
                                            duration: Duration(seconds: 2),
                                          ),
                                        );
                                      },
                                      tooltip: 'Copy UPI ID',
                                    ),
                                  ),
                                ),
                              ] else if (_selectedPaymentMethod == 'bank') ...[
                                // Bank Details Section
                                Text(
                                  'Bank Details',
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppConstants.primaryColor,
                                      ),
                                ),
                                const SizedBox(height: AppConstants.paddingMedium),
                                _buildBankDetailField(
                                  'Bank Name',
                                  _paymentDetails!.bankName,
                                  Icons.account_balance,
                                ),
                                const SizedBox(height: AppConstants.paddingMedium),
                                _buildBankDetailField(
                                  'Account Holder Name',
                                  _paymentDetails!.accountHolderName,
                                  Icons.person,
                                ),
                                const SizedBox(height: AppConstants.paddingMedium),
                                _buildBankDetailField(
                                  'Account Number',
                                  _paymentDetails!.accountNumber,
                                  Icons.credit_card,
                                  onCopy: () {
                                    Clipboard.setData(ClipboardData(text: _paymentDetails!.accountNumber));
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Account Number copied to clipboard'),
                                        backgroundColor: AppConstants.successColor,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(height: AppConstants.paddingMedium),
                                _buildBankDetailField(
                                  'IFSC Code',
                                  _paymentDetails!.ifscCode,
                                  Icons.numbers,
                                  onCopy: () {
                                    Clipboard.setData(ClipboardData(text: _paymentDetails!.ifscCode));
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('IFSC Code copied to clipboard'),
                                        backgroundColor: AppConstants.successColor,
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppConstants.paddingLarge),
                    ],

                    // Transaction ID (Optional)
                    TextFormField(
                      controller: _transactionIdController,
                      decoration: InputDecoration(
                        labelText: 'Transaction ID (Optional)',
                        prefixIcon: const Icon(Icons.receipt),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMedium),
                        ),
                        helperText: 'Enter transaction ID after payment',
                      ),
                    ),
                    const SizedBox(height: AppConstants.paddingXLarge),

                    // Submit Button
                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _isSubmitting ? null : _handlePayment,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppConstants.successColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppConstants.radiusMedium),
                          ),
                        ),
                        child: _isSubmitting
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text(
                                'Confirm Payment',
                                style: TextStyle(
                                  fontSize: AppConstants.fontSizeLarge,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.paddingSmall),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              color: Colors.grey.shade600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentDetail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppConstants.paddingSmall),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: AppConstants.fontSizeSmall,
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBankDetailField(String label, String value, IconData icon, {VoidCallback? onCopy}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppConstants.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            icon,
            color: AppConstants.primaryColor,
          ),
        ),
        title: Text(
          label,
          style: TextStyle(
            fontSize: AppConstants.fontSizeSmall,
            color: Colors.grey.shade600,
          ),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(
            fontSize: AppConstants.fontSizeLarge,
            fontWeight: FontWeight.bold,
            color: AppConstants.textPrimary,
          ),
        ),
        trailing: onCopy != null
            ? IconButton(
                icon: const Icon(Icons.copy, color: AppConstants.primaryColor),
                onPressed: onCopy,
                tooltip: 'Copy $label',
              )
            : null,
      ),
    );
  }
}


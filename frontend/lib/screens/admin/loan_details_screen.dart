import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../constants/app_constants.dart';
import '../../models/loan_model.dart';
import '../../services/loan_service.dart';

class LoanDetailsScreen extends StatefulWidget {
  final String loanId;

  const LoanDetailsScreen({super.key, required this.loanId});

  @override
  State<LoanDetailsScreen> createState() => _LoanDetailsScreenState();
}

class _LoanDetailsScreenState extends State<LoanDetailsScreen> {
  final _loanService = LoanService();
  LoanModel? _loan;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadLoanDetails();
  }

  Future<void> _loadLoanDetails() async {
    setState(() => _isLoading = true);

    final result = await _loanService.getLoanById(widget.loanId);

    if (result['success']) {
      setState(() {
        _loan = result['loan'];
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message']),
            backgroundColor: AppConstants.errorColor,
          ),
        );
      }
    }
  }

  Future<void> _verifyPayment(String paymentId) async {
    final result = await _loanService.verifyPayment(paymentId);

    if (result['success']) {
      // Reload loan details to get updated payment status
      await _loadLoanDetails();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Payment verified successfully'),
            backgroundColor: AppConstants.successColor,
          ),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result['message'] ?? 'Failed to verify payment'),
            backgroundColor: AppConstants.errorColor,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Loan Details'),
        elevation: 0,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _loan == null
              ? const Center(child: Text('Loan not found'))
              : RefreshIndicator(
                  onRefresh: _loadLoanDetails,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        // Header Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(AppConstants.paddingLarge),
                          decoration: BoxDecoration(
                            gradient: AppConstants.primaryGradient,
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(AppConstants.radiusLarge),
                              bottomRight: Radius.circular(AppConstants.radiusLarge),
                            ),
                          ),
                          child: Column(
                            children: [
                              const CircleAvatar(
                                radius: 40,
                                backgroundColor: Colors.white,
                                child: Icon(
                                  Icons.person,
                                  size: 50,
                                  color: AppConstants.primaryColor,
                                ),
                              ),
                              const SizedBox(height: AppConstants.paddingMedium),
                              Text(
                                _loan!.customerName,
                                style: const TextStyle(
                                  fontSize: AppConstants.fontSizeHeading,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: AppConstants.paddingSmall),
                              Text(
                                'ID: ${_loan!.customerId}',
                                style: const TextStyle(
                                  fontSize: AppConstants.fontSizeMedium,
                                  color: Colors.white70,
                                ),
                              ),
                              Text(
                                _loan!.customerMobile,
                                style: const TextStyle(
                                  fontSize: AppConstants.fontSizeMedium,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(AppConstants.paddingMedium),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Status Card
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Status',
                                        style: TextStyle(
                                          fontSize: AppConstants.fontSizeLarge,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: AppConstants.paddingMedium,
                                          vertical: AppConstants.paddingSmall,
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppConstants.getStatusColor(_loan!.status)
                                              .withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(
                                              AppConstants.radiusSmall),
                                        ),
                                        child: Text(
                                          AppConstants.getStatusLabel(_loan!.status),
                                          style: TextStyle(
                                            fontSize: AppConstants.fontSizeMedium,
                                            fontWeight: FontWeight.bold,
                                            color:
                                                AppConstants.getStatusColor(_loan!.status),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppConstants.paddingMedium),

                              // Loan Amount Details
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Loan Amount Details',
                                        style: TextStyle(
                                          fontSize: AppConstants.fontSizeLarge,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: AppConstants.paddingMedium),
                                      _buildDetailRow('Principal Amount',
                                          '₹${_loan!.principalAmount.toStringAsFixed(0)}'),
                                      _buildDetailRow('Interest Rate',
                                          '${_loan!.interestRate.toStringAsFixed(2)}%'),
                                      _buildDetailRow('Total Amount',
                                          '₹${_loan!.totalAmount.toStringAsFixed(0)}'),
                                      _buildDetailRow('Paid Amount',
                                          '₹${_loan!.paidAmount.toStringAsFixed(0)}',
                                          valueColor: AppConstants.successColor),
                                      _buildDetailRow('Remaining Amount',
                                          '₹${_loan!.remainingAmount.toStringAsFixed(0)}',
                                          valueColor: AppConstants.errorColor),
                                      _buildDetailRow('Daily Amount',
                                          '₹${_loan!.dailyAmount.toStringAsFixed(0)}'),
                                      const SizedBox(height: AppConstants.paddingMedium),
                                      LinearProgressIndicator(
                                        value: _loan!.progressPercentage / 100,
                                        backgroundColor: Colors.grey.shade200,
                                        valueColor: AlwaysStoppedAnimation<Color>(
                                          AppConstants.getStatusColor(_loan!.status),
                                        ),
                                        minHeight: 8,
                                      ),
                                      const SizedBox(height: AppConstants.paddingSmall),
                                      Text(
                                        '${_loan!.progressPercentage.toStringAsFixed(1)}% completed',
                                        style: TextStyle(
                                          fontSize: AppConstants.fontSizeMedium,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppConstants.paddingMedium),

                              // Payment Details
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Payment Details',
                                        style: TextStyle(
                                          fontSize: AppConstants.fontSizeLarge,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: AppConstants.paddingMedium),
                                      _buildDetailRow('Payment Frequency',
                                          AppConstants.getPaymentFrequencyLabel(_loan!.paymentFrequency)),
                                      _buildDetailRow(
                                          'Days Paid', '${_loan!.daysPaid}',
                                          valueColor: AppConstants.successColor),
                                      _buildDetailRow(
                                          'Days Remaining', '${_loan!.daysRemaining}',
                                          valueColor: AppConstants.warningColor),
                                      _buildDetailRow(
                                          'Total Days', '${_loan!.totalDays}'),
                                      _buildDetailRow('Start Date',
                                          DateFormat(AppConstants.dateFormat).format(_loan!.startDate)),
                                      _buildDetailRow('Expected End Date',
                                          DateFormat(AppConstants.dateFormat).format(_loan!.expectedEndDate)),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppConstants.paddingMedium),

                              // Payment History
                              Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(AppConstants.paddingMedium),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            'Payment History',
                                            style: TextStyle(
                                              fontSize: AppConstants.fontSizeLarge,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            '${_loan!.payments.length} payments',
                                            style: TextStyle(
                                              fontSize: AppConstants.fontSizeMedium,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: AppConstants.paddingMedium),
                                      _loan!.payments.isEmpty
                                          ? Center(
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                    AppConstants.paddingLarge),
                                                child: Text(
                                                  'No payments yet',
                                                  style: TextStyle(
                                                    color: Colors.grey.shade600,
                                                  ),
                                                ),
                                              ),
                                            )
                                          : ListView.separated(
                                              shrinkWrap: true,
                                              physics: const NeverScrollableScrollPhysics(),
                                              itemCount: _loan!.payments.length,
                                              separatorBuilder: (context, index) =>
                                                  const Divider(),
                                              itemBuilder: (context, index) {
                                                final payment =
                                                    _loan!.payments[index];
                                                return ListTile(
                                                  contentPadding: EdgeInsets.zero,
                                                  leading: CircleAvatar(
                                                    backgroundColor:
                                                        AppConstants.successColor
                                                            .withOpacity(0.1),
                                                    child: Text(
                                                      'D${payment.dayNumber}',
                                                      style: const TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        color:
                                                            AppConstants.successColor,
                                                      ),
                                                    ),
                                                  ),
                                                  title: Text(
                                                    '₹${payment.amount.toStringAsFixed(0)}',
                                                    style: const TextStyle(
                                                      fontWeight: FontWeight.bold,
                                                    ),
                                                  ),
                                                  subtitle: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        DateFormat(
                                                                AppConstants.dateTimeFormat)
                                                            .format(payment.paymentDate),
                                                      ),
                                                      if (payment.transactionId != null)
                                                        Text(
                                                          'Txn: ${payment.transactionId}',
                                                          style: TextStyle(
                                                            fontSize: 12,
                                                            color: Colors.grey.shade600,
                                                          ),
                                                        ),
                                                      Text(
                                                        AppConstants.getPaymentMethodLabel(payment.paymentMethod),
                                                        style: TextStyle(
                                                          fontSize: 12,
                                                          color: Colors.grey.shade600,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  trailing: payment.isVerified
                                                      ? Icon(
                                                          Icons.verified,
                                                          color: AppConstants.successColor,
                                                        )
                                                      : IconButton(
                                                          icon: const Icon(Icons.verified_outlined),
                                                          color: AppConstants.warningColor,
                                                          onPressed: () => _verifyPayment(payment.id),
                                                          tooltip: 'Verify Payment',
                                                        ),
                                                );
                                              },
                                            ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? valueColor}) {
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
            style: TextStyle(
              fontSize: AppConstants.fontSizeMedium,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}


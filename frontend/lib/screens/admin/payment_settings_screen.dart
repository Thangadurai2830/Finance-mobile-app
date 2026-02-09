import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../constants/app_constants.dart';
import '../../models/payment_details_model.dart';
import '../../services/payment_details_service.dart';
import 'dart:typed_data';

class PaymentSettingsScreen extends StatefulWidget {
  const PaymentSettingsScreen({super.key});

  @override
  State<PaymentSettingsScreen> createState() => _PaymentSettingsScreenState();
}

class _PaymentSettingsScreenState extends State<PaymentSettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _upiIdController = TextEditingController();
  final _bankNameController = TextEditingController();
  final _accountNumberController = TextEditingController();
  final _ifscCodeController = TextEditingController();
  final _accountHolderNameController = TextEditingController();
  final _paymentDetailsService = PaymentDetailsService();

  bool _isLoading = true;
  bool _isSaving = false;
  String? _qrCodeUrl;
  XFile? _selectedQRImage;
  Uint8List? _selectedQRImageBytes;

  @override
  void initState() {
    super.initState();
    _loadPaymentDetails();
  }

  @override
  void dispose() {
    _upiIdController.dispose();
    _bankNameController.dispose();
    _accountNumberController.dispose();
    _ifscCodeController.dispose();
    _accountHolderNameController.dispose();
    super.dispose();
  }

  Future<void> _loadPaymentDetails() async {
    setState(() => _isLoading = true);

    final result = await _paymentDetailsService.getPaymentDetails();

    if (result['success']) {
      final paymentDetails = result['paymentDetails'] as PaymentDetailsModel;
      setState(() {
        _qrCodeUrl = paymentDetails.qrCodeUrl;
        _upiIdController.text = paymentDetails.upiId;
        _bankNameController.text = paymentDetails.bankName;
        _accountNumberController.text = paymentDetails.accountNumber;
        _ifscCodeController.text = paymentDetails.ifscCode;
        _accountHolderNameController.text = paymentDetails.accountHolderName;
        _isLoading = false;
      });
    } else {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _pickQRImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      // Read bytes for all platforms (works on web and mobile)
      final bytes = await pickedFile.readAsBytes();
      if (mounted) {
        setState(() {
          _selectedQRImage = pickedFile;
          _selectedQRImageBytes = bytes;
        });
      }
    }
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    // TODO: Upload QR image to Firebase Storage and get URL
    String qrUrl = _qrCodeUrl ?? '';
    if (_selectedQRImage != null) {
      // In real implementation, upload to Firebase Storage
      // For now, using placeholder
      qrUrl = 'uploaded_qr_url';
    }

    final result = await _paymentDetailsService.updatePaymentDetails(
      qrCodeUrl: qrUrl,
      upiId: _upiIdController.text.trim(),
      bankName: _bankNameController.text.trim(),
      accountNumber: _accountNumberController.text.trim(),
      ifscCode: _ifscCodeController.text.trim(),
      accountHolderName: _accountHolderNameController.text.trim(),
    );

    setState(() => _isSaving = false);

    if (!mounted) return;

    if (result['success']) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Payment details updated successfully'),
          backgroundColor: AppConstants.successColor,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result['message']),
          backgroundColor: AppConstants.errorColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Settings'),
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
                    // QR Code Section
                    Text(
                      'QR Code',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryColor,
                          ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                      ),
                      child: _selectedQRImage != null && _selectedQRImageBytes != null
                          ? ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(AppConstants.radiusMedium),
                              child: Image.memory(
                                _selectedQRImageBytes!,
                                fit: BoxFit.contain,
                              ),
                            )
                          : _selectedQRImage != null
                              ? const Center(
                                  child: CircularProgressIndicator(),
                                )
                              : _qrCodeUrl != null && _qrCodeUrl!.isNotEmpty
                                  ? ClipRRect(
                                      borderRadius:
                                          BorderRadius.circular(AppConstants.radiusMedium),
                                      child: Image.network(
                                        _qrCodeUrl!,
                                        fit: BoxFit.contain,
                                        errorBuilder: (context, error, stackTrace) =>
                                            const Center(
                                          child: Icon(
                                            Icons.qr_code,
                                            size: 80,
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                    )
                                  : const Center(
                                      child: Icon(
                                        Icons.qr_code,
                                        size: 80,
                                        color: Colors.grey,
                                      ),
                                    ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    OutlinedButton.icon(
                      onPressed: _pickQRImage,
                      icon: const Icon(Icons.upload),
                      label: const Text('Upload QR Code'),
                    ),
                    const SizedBox(height: AppConstants.paddingLarge),

                    // UPI Details
                    Text(
                      'UPI Details',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryColor,
                          ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    TextFormField(
                      controller: _upiIdController,
                      decoration: InputDecoration(
                        labelText: 'UPI ID',
                        prefixIcon: const Icon(Icons.account_balance_wallet),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMedium),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter UPI ID';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.paddingLarge),

                    // Bank Details
                    Text(
                      'Bank Details',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppConstants.primaryColor,
                          ),
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    TextFormField(
                      controller: _bankNameController,
                      decoration: InputDecoration(
                        labelText: 'Bank Name',
                        prefixIcon: const Icon(Icons.account_balance),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMedium),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter bank name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    TextFormField(
                      controller: _accountHolderNameController,
                      decoration: InputDecoration(
                        labelText: 'Account Holder Name',
                        prefixIcon: const Icon(Icons.person),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMedium),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter account holder name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    TextFormField(
                      controller: _accountNumberController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Account Number',
                        prefixIcon: const Icon(Icons.credit_card),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMedium),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter account number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.paddingMedium),

                    TextFormField(
                      controller: _ifscCodeController,
                      textCapitalization: TextCapitalization.characters,
                      decoration: InputDecoration(
                        labelText: 'IFSC Code',
                        prefixIcon: const Icon(Icons.numbers),
                        border: OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(AppConstants.radiusMedium),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter IFSC code';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppConstants.paddingXLarge),

                    // Save Button
                    SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _isSaving ? null : _handleSave,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppConstants.primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(AppConstants.radiusMedium),
                          ),
                        ),
                        child: _isSaving
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text(
                                'Save Settings',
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
}


const PaymentDetails = require('../models/PaymentDetails');

// @desc    Get payment details
// @route   GET /api/payment-details
// @access  Private
exports.getPaymentDetails = async (req, res) => {
  try {
    const paymentDetails = await PaymentDetails.getPaymentDetails();

    res.status(200).json({
      success: true,
      paymentDetails
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message || 'Failed to get payment details'
    });
  }
};

// @desc    Update payment details
// @route   PUT /api/payment-details
// @access  Private/Admin
exports.updatePaymentDetails = async (req, res) => {
  try {
    const {
      qrCodeUrl,
      upiId,
      bankName,
      accountNumber,
      ifscCode,
      accountHolderName
    } = req.body;

    // Get or create payment details
    let paymentDetails = await PaymentDetails.findOne();
    
    if (!paymentDetails) {
      paymentDetails = await PaymentDetails.create({
        qrCodeUrl: qrCodeUrl || '',
        upiId: upiId || '',
        bankName: bankName || '',
        accountNumber: accountNumber || '',
        ifscCode: ifscCode || '',
        accountHolderName: accountHolderName || ''
      });
    } else {
      // Update existing
      if (qrCodeUrl !== undefined) paymentDetails.qrCodeUrl = qrCodeUrl;
      if (upiId !== undefined) paymentDetails.upiId = upiId;
      if (bankName !== undefined) paymentDetails.bankName = bankName;
      if (accountNumber !== undefined) paymentDetails.accountNumber = accountNumber;
      if (ifscCode !== undefined) paymentDetails.ifscCode = ifscCode;
      if (accountHolderName !== undefined) paymentDetails.accountHolderName = accountHolderName;
      
      await paymentDetails.save();
    }

    res.status(200).json({
      success: true,
      message: 'Payment details updated successfully',
      paymentDetails
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message || 'Failed to update payment details'
    });
  }
};


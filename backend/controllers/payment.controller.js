const Loan = require('../models/Loan');

// @desc    Make payment
// @route   POST /api/payments
// @access  Private
exports.makePayment = async (req, res) => {
  try {
    const { loanId, amount, paymentMethod, transactionId } = req.body;
    const user = req.user;

    // Validation
    if (!loanId || !amount || !paymentMethod) {
      return res.status(400).json({
        success: false,
        message: 'Please provide loanId, amount, and paymentMethod'
      });
    }

    // Find loan
    const loan = await Loan.findById(loanId);
    if (!loan) {
      return res.status(404).json({
        success: false,
        message: 'Loan not found'
      });
    }

    // Check if user has access
    if (user.role === 'customer' && loan.customerId !== user.customerId && loan.customerId !== user._id.toString()) {
      return res.status(403).json({
        success: false,
        message: 'Access denied'
      });
    }

    // Calculate day number
    const verifiedPayments = loan.payments.filter(p => p.isVerified);
    const dayNumber = verifiedPayments.length + 1;

    // Create payment
    const payment = {
      amount: parseFloat(amount),
      paymentDate: new Date(),
      dayNumber,
      paymentMethod,
      transactionId: transactionId || null,
      isVerified: user.role === 'admin', // Auto-verify if admin
      createdAt: new Date()
    };

    loan.payments.push(payment);
    
    // Update loan calculations
    loan.updateCalculations();
    await loan.save();

    // Get the created payment with ID
    const createdPayment = loan.payments[loan.payments.length - 1];

    res.status(201).json({
      success: true,
      message: 'Payment recorded successfully',
      payment: createdPayment,
      loan: {
        id: loan._id,
        paidAmount: loan.paidAmount,
        remainingAmount: loan.remainingAmount,
        daysPaid: loan.daysPaid,
        daysRemaining: loan.daysRemaining,
        status: loan.status
      }
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message || 'Failed to make payment'
    });
  }
};

// @desc    Verify payment
// @route   PUT /api/payments/:id/verify
// @access  Private/Admin
exports.verifyPayment = async (req, res) => {
  try {
    const { id } = req.params;

    // Find loan with payment
    const loan = await Loan.findOne({ 'payments._id': id });
    
    if (!loan) {
      return res.status(404).json({
        success: false,
        message: 'Payment not found'
      });
    }

    // Find payment
    const payment = loan.payments.id(id);
    if (!payment) {
      return res.status(404).json({
        success: false,
        message: 'Payment not found'
      });
    }

    // Verify payment
    payment.isVerified = true;
    
    // Update loan calculations
    loan.updateCalculations();
    await loan.save();

    res.status(200).json({
      success: true,
      message: 'Payment verified successfully',
      payment: payment,
      loan: {
        id: loan._id,
        paidAmount: loan.paidAmount,
        remainingAmount: loan.remainingAmount,
        daysPaid: loan.daysPaid,
        daysRemaining: loan.daysRemaining,
        status: loan.status
      }
    });
  } catch (error) {
    res.status(500).json({
      success: false,
      message: error.message || 'Failed to verify payment'
    });
  }
};

